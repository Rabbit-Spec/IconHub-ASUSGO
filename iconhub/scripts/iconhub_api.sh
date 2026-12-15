#!/bin/sh

export KSROOT=/koolshare
export PATH="/koolshare/bin:/usr/bin:/sbin:/bin:/usr/sbin:$PATH"
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh" >/dev/null 2>&1 || true

USERICON_DIR="/jffs/usericon"
UPLOAD_DIR="/tmp/upload"
LEASES_FILE="/var/lib/misc/dnsmasq.leases"
ARP_FILE="/proc/net/arp"

if ! type http_response >/dev/null 2>&1; then
	http_response() {
		printf '%s\n' "$1"
	}
fi

b64_encode() {
	if [ -x /koolshare/bin/base64_encode ]; then
		/koolshare/bin/base64_encode 2>/dev/null | tr -d '\r\n'
	elif which base64_encode >/dev/null 2>&1; then
		base64_encode 2>/dev/null | tr -d '\r\n'
	elif which base64 >/dev/null 2>&1; then
		base64 2>/dev/null | tr -d '\r\n'
	elif which openssl >/dev/null 2>&1; then
		openssl base64 -A 2>/dev/null | tr -d '\r\n'
	else
		cat
	fi
}

# Do NOT overwrite $ACTION, which base.sh sets to $1 for http_response callback
case "$1" in
	''|*[!0-9]*)
		CMD="$1"
		;;
	*)
		CMD="$2"
		;;
esac

norm_mac() {
	printf '%s' "$1" | tr -d ':- \r\n\t' | tr 'a-f' 'A-F'
}

is_valid_mac() {
	printf '%s' "$1" | grep -Eq '^[0-9A-F]{12}$'
}

# 按请求隔离临时输出文件名，避免刷新、批量读头像、中转拉取并发写入同一路径相互覆盖
consume_req_suffix() {
	local raw clean
	raw=$(dbus get iconhub_req_id 2>/dev/null)
	[ -n "$raw" ] && dbus remove iconhub_req_id >/dev/null 2>&1 || true
	clean=$(printf '%s' "$raw" | tr -cd 'A-Za-z0-9_' | cut -c 1-24)
	if [ -n "$clean" ]; then
		printf '_%s' "$clean"
	else
		printf ''
	fi
}

prune_temp_files() {
	local oldf
	ls -1t "$UPLOAD_DIR"/iconhub_*.txt 2>/dev/null | sed -n '9,$p' | while IFS= read -r oldf; do
		[ -n "$oldf" ] && rm -f "$oldf" >/dev/null 2>&1
	done
}

collect_wl_assoc() {
	local out_file wif if_list seen_ifs=""
	out_file="$1"
	: > "$out_file"
	which wl >/dev/null 2>&1 || return 0

	if_list=$(nvram get wl_ifnames 2>/dev/null)
	for wif in $if_list wl0.1 wl0.2 wl1.1 wl1.2 wl2.1 wl2.2; do
		[ -n "$wif" ] || continue
		case " $seen_ifs " in
			*" $wif "*) continue ;;
		esac
		seen_ifs="$seen_ifs $wif"
		if [ -e "/sys/class/net/$wif" ]; then
			wl -i "$wif" assoclist 2>/dev/null >> "$out_file" || true
		fi
	done
}

list_clients() {
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	local suf tmp_custom tmp_static tmp_icons tmp_wl tmp_out dst_out f bn
	suf=$(consume_req_suffix)
	tmp_custom="/tmp/iconhub_custom_$$.tmp"
	tmp_static="/tmp/iconhub_static_$$.tmp"
	tmp_icons="/tmp/iconhub_icons_$$.tmp"
	tmp_wl="/tmp/iconhub_wl_$$.tmp"
	tmp_out="${UPLOAD_DIR}/.iconhub_clients_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_clients${suf}.txt"

	nvram get custom_clientlist 2>/dev/null > "$tmp_custom" || : > "$tmp_custom"
	nvram get dhcp_staticlist 2>/dev/null > "$tmp_static" || : > "$tmp_static"
	collect_wl_assoc "$tmp_wl"

	: > "$tmp_icons"
	if [ -d "$USERICON_DIR" ]; then
		for f in "$USERICON_DIR"/*.log; do
			[ -f "$f" ] || continue
			bn=$(basename "$f" .log | tr 'a-f' 'A-F')
			if is_valid_mac "$bn"; then
				printf '%s\n' "$bn" >> "$tmp_icons"
			fi
		done
	fi

	awk -v custom_path="$tmp_custom" -v static_path="$tmp_static" -v icons_path="$tmp_icons" \
		-v leases_path="$LEASES_FILE" -v arp_path="$ARP_FILE" -v wl_path="$tmp_wl" '
	function norm(m,    s) {
		s = toupper(m)
		gsub(/[^0-9A-F]/, "", s)
		if (length(s) != 12) return ""
		return s
	}
	function clean_str(s) {
		gsub(/[\r\n\t|]/, " ", s)
		gsub(/^ +| +$/, "", s)
		return s
	}
	BEGIN {
		while ((getline line < icons_path) > 0) {
			m = norm(line)
			if (m != "") {
				macs[m] = 1
				has_icon[m] = 1
			}
		}
		close(icons_path)

		custom_all = ""
		while ((getline line < custom_path) > 0) {
			custom_all = custom_all line
		}
		close(custom_path)
		n_cu = split(custom_all, cu_recs, "<")
		for (i = 1; i <= n_cu; i++) {
			if (cu_recs[i] == "") continue
			n_p = split(cu_recs[i], parts, ">")
			if (n_p >= 2) {
				m = norm(parts[2])
				if (m != "") {
					macs[m] = 1
					nm = clean_str(parts[1])
					if (nm != "") custom_name[m] = nm
				}
			}
		}

		# 静态 DHCP 绑定作为租约过期离线设备的 IP 兜底，后续租约与 ARP 表可覆盖
		static_all = ""
		while ((getline line < static_path) > 0) {
			static_all = static_all line
		}
		close(static_path)
		n_st = split(static_all, st_recs, "<")
		for (i = 1; i <= n_st; i++) {
			if (st_recs[i] == "") continue
			n_p = split(st_recs[i], parts, ">")
			if (n_p >= 2) {
				m = norm(parts[1])
				sip = clean_str(parts[2])
				if (m != "" && sip ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) {
					macs[m] = 1
					ip_map[m] = sip
				}
			}
		}

		while ((getline line < leases_path) > 0) {
			n_l = split(line, f, /[ \t]+/)
			if (n_l >= 4) {
				m = norm(f[2])
				if (m != "") {
					macs[m] = 1
					if (f[3] != "" && f[3] != "*") ip_map[m] = f[3]
					hn = clean_str(f[4])
					if (hn != "" && hn != "*") lease_name[m] = hn
				}
			}
		}
		close(leases_path)

		line_no = 0
		while ((getline line < arp_path) > 0) {
			line_no++
			if (line_no == 1) continue
			n_a = split(line, f, /[ \t]+/)
			if (n_a >= 4) {
				m = norm(f[4])
				if (m != "" && m != "000000000000") {
					macs[m] = 1
					if (f[1] != "" && f[1] != "0.0.0.0") ip_map[m] = f[1]
					if (f[3] != "0x0") online[m] = 1
				}
			}
		}
		close(arp_path)

		# 休眠 Wi-Fi 设备 ARP 可能老化失效，仅对已知客户端补充无线在线状态，不注入无 IP 的 MLO/回程链路 MAC
		while ((getline line < wl_path) > 0) {
			n_w = split(line, f, /[ \t]+/)
			if (n_w >= 2) {
				m = norm(f[2])
				if (m != "" && m != "000000000000" && (m in macs)) {
					online[m] = 1
				}
			}
		}
		close(wl_path)

		for (m in macs) {
			nm = custom_name[m]
			if (nm == "") nm = lease_name[m]
			if (nm == "") nm = substr(m,1,2) ":" substr(m,3,2) ":" substr(m,5,2) ":" substr(m,7,2) ":" substr(m,9,2) ":" substr(m,11,2)
			ip = (ip_map[m] != "") ? ip_map[m] : "-"
			on = (online[m] == 1 && ip != "-") ? 1 : 0
			ic = (has_icon[m] == 1) ? 1 : 0
			printf "%s|%s|%d|%d|%s\n", m, ip, on, ic, nm
		}
	}' > "$tmp_out"

	rm -f "$tmp_custom" "$tmp_static" "$tmp_icons" "$tmp_wl"
	if mv -f "$tmp_out" "$dst_out"; then
		prune_temp_files
		http_response "OK"
	else
		rm -f "$tmp_out"
		http_response "ERR:WRITE_CLIENTS_FAILED"
	fi
}

get_all_client_icons() {
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	local suf tmp_out dst_out f bn uri
	suf=$(consume_req_suffix)
	tmp_out="${UPLOAD_DIR}/.iconhub_icons_all_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_icons${suf}.txt"
	: > "$tmp_out"

	if [ -d "$USERICON_DIR" ]; then
		for f in "$USERICON_DIR"/*.log; do
			[ -f "$f" ] || continue
			bn=$(basename "$f" .log | tr 'a-f' 'A-F')
			is_valid_mac "$bn" || continue
			uri=$(head -n 1 "$f" 2>/dev/null | tr -d '\r\n')
			case "$uri" in
				data:image/*)
					printf '%s|%s\n' "$bn" "$uri" >> "$tmp_out"
					;;
			esac
		done
	fi

	if mv -f "$tmp_out" "$dst_out"; then
		prune_temp_files
		http_response "OK"
	else
		rm -f "$tmp_out"
		http_response "ERR:WRITE_ICONS_TEMP_FAILED"
	fi
}

get_client_icon() {
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	local suf raw_mac mac icon_file tmp_out dst_out
	suf=$(consume_req_suffix)
	raw_mac=$(dbus get iconhub_target_mac 2>/dev/null)
	dbus remove iconhub_target_mac >/dev/null 2>&1 || true

	mac=$(norm_mac "$raw_mac")
	if ! is_valid_mac "$mac"; then
		http_response "ERR:INVALID_MAC"
		return
	fi

	icon_file="${USERICON_DIR}/${mac}.log"
	tmp_out="${UPLOAD_DIR}/.iconhub_icon_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_icon${suf}.txt"

	if [ -f "$icon_file" ]; then
		head -n 1 "$icon_file" 2>/dev/null | tr -d '\r\n' > "$tmp_out"
	else
		: > "$tmp_out"
	fi

	if mv -f "$tmp_out" "$dst_out"; then
		prune_temp_files
		http_response "OK"
	else
		rm -f "$tmp_out"
		http_response "ERR:WRITE_ICON_TEMP_FAILED"
	fi
}

reset_md5_index() {
	rm -f "${USERICON_DIR}/usericon_md5.json" >/dev/null 2>&1 || true
	http_response "OK"
}

save_config() {
	local repo branch mirror custom_mirror icon_size
	repo=$(dbus get iconhub_repo 2>/dev/null | tr -d ' \r\n\t')
	branch=$(dbus get iconhub_branch 2>/dev/null | tr -d ' \r\n\t')
	mirror=$(dbus get iconhub_mirror 2>/dev/null | tr -d ' \r\n\t')
	custom_mirror=$(dbus get iconhub_custom_mirror 2>/dev/null | tr -d ' \r\n\t' | sed 's:/*$::')
	icon_size=$(dbus get iconhub_icon_size 2>/dev/null | tr -d ' \r\n\t')

	if ! printf '%s' "$repo" | grep -Eq '^[A-Za-z0-9._-]+/[A-Za-z0-9._-]+$'; then
		repo="Rabbit-Spec/ASUS_Router_Icon"
	fi
	if ! printf '%s' "$branch" | grep -Eq '^[A-Za-z0-9._/-]+$'; then
		branch="main"
	fi
	case "$mirror" in
		auto|fastly|gcore|cdn|ghfast|ghproxy|raw|custom) ;;
		*) mirror="auto" ;;
	esac
	case "$icon_size" in
		64|96|128) ;;
		*) icon_size="128" ;;
	esac
	if [ -n "$custom_mirror" ]; then
		case "$custom_mirror" in
			http://*|https://*) ;;
			*) custom_mirror="" ;;
		esac
	fi

	dbus set iconhub_repo="$repo"
	dbus set iconhub_branch="$branch"
	dbus set iconhub_mirror="$mirror"
	dbus set iconhub_custom_mirror="$custom_mirror"
	dbus set iconhub_icon_size="$icon_size"
	http_response "OK"
}

proxy_fetch() {
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	local suf url tmp_bin tmp_out dst_out sz
	suf=$(consume_req_suffix)
	url=$(dbus get iconhub_proxy_url 2>/dev/null | tr -d '\r\n')
	dbus remove iconhub_proxy_url >/dev/null 2>&1 || true

	case "$url" in
		http://*|https://*) ;;
		*)
			http_response "ERR:INVALID_URL"
			return
			;;
	esac

	if printf '%s' "$url" | grep -Eq '[[:space:]"'\''<>]'; then
		http_response "ERR:UNSAFE_URL"
		return
	fi

	if ! which curl >/dev/null 2>&1; then
		http_response "ERR:NO_CURL"
		return
	fi

	tmp_bin="/tmp/iconhub_fetch_$$.bin"
	if ! curl -fsSL --connect-timeout 8 --max-time 15 "$url" 2>/dev/null | head -c 524289 > "$tmp_bin"; then
		rm -f "$tmp_bin"
		http_response "ERR:FETCH_FAILED"
		return
	fi

	sz=$(wc -c < "$tmp_bin" | tr -d ' ')
	if [ -z "$sz" ] || [ "$sz" -eq 0 ]; then
		rm -f "$tmp_bin"
		http_response "ERR:EMPTY_RESPONSE"
		return
	fi
	if [ "$sz" -gt 524288 ]; then
		rm -f "$tmp_bin"
		http_response "ERR:RESPONSE_TOO_LARGE"
		return
	fi

	tmp_out="${UPLOAD_DIR}/.iconhub_proxy_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_proxy${suf}.txt"
	b64_encode < "$tmp_bin" > "$tmp_out"
	rm -f "$tmp_bin"

	if [ ! -s "$tmp_out" ]; then
		rm -f "$tmp_out"
		http_response "ERR:ENCODE_FAILED"
		return
	fi

	if mv -f "$tmp_out" "$dst_out"; then
		prune_temp_files
		http_response "OK"
	else
		rm -f "$tmp_out"
		http_response "ERR:WRITE_PROXY_TEMP_FAILED"
	fi
}

case "$CMD" in
	list_clients)
		list_clients
		;;
	get_all_client_icons)
		get_all_client_icons
		;;
	get_client_icon)
		get_client_icon
		;;
	reset_md5_index)
		reset_md5_index
		;;
	save_config)
		save_config
		;;
	proxy_fetch)
		proxy_fetch
		;;
	*)
		http_response "ERR:UNKNOWN_ACTION"
		exit 1
		;;
esac
