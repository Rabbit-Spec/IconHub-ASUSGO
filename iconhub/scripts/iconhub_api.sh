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
	# 部分固件自带的 base64_encode 在 400 KiB 后截断，优先使用流式编码。
	if which base64 >/dev/null 2>&1; then
		base64 2>/dev/null | tr -d '\r\n'
	elif [ -x /koolshare/bin/base64_encode ]; then
		/koolshare/bin/base64_encode 2>/dev/null | tr -d '\r\n'
	elif which base64_encode >/dev/null 2>&1; then
		base64_encode 2>/dev/null | tr -d '\r\n'
	elif which openssl >/dev/null 2>&1; then
		openssl base64 -A 2>/dev/null | tr -d '\r\n'
	else
		cat
	fi
}

# 使用 POSIX awk 解码 Base64，规避不同路由器 BusyBox base64 参数或解码命令缺失差异
b64_decode() {
	LC_ALL=C awk '
	BEGIN {
		b64c = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		for (i = 1; i <= 64; i++) b64v[substr(b64c, i, 1)] = i - 1
		for (i = 1; i < 256; i++) chr[i] = sprintf("%c", i)
	}
	{
		gsub(/[^A-Za-z0-9+\/=]/, "", $0)
		s = s $0
	}
	END {
		len = length(s)
		out = ""
		for (i = 1; i <= len; i += 4) {
			c1 = substr(s, i, 1); c2 = substr(s, i+1, 1)
			c3 = substr(s, i+2, 1); c4 = substr(s, i+3, 1)
			if (!(c1 in b64v) || !(c2 in b64v)) break
			v1 = b64v[c1]; v2 = b64v[c2]
			b1 = int(v1 * 4 + int(v2 / 16))
			if (b1 > 0) out = out chr[b1]
			if (c3 != "=" && (c3 in b64v)) {
				v3 = b64v[c3]
				b2 = ((v2 % 16) * 16) + int(v3 / 4)
				if (b2 > 0) out = out chr[b2]
				if (c4 != "=" && (c4 in b64v)) {
					v4 = b64v[c4]
					b3 = ((v3 % 4) * 64) + v4
					if (b3 > 0) out = out chr[b3]
				}
			}
		}
		printf "%s", out
	}'
}

colon_mac() {
	printf '%s%s:%s%s:%s%s:%s%s:%s%s:%s%s' \
		"$(printf '%s' "$1" | cut -c1)" "$(printf '%s' "$1" | cut -c2)" \
		"$(printf '%s' "$1" | cut -c3)" "$(printf '%s' "$1" | cut -c4)" \
		"$(printf '%s' "$1" | cut -c5)" "$(printf '%s' "$1" | cut -c6)" \
		"$(printf '%s' "$1" | cut -c7)" "$(printf '%s' "$1" | cut -c8)" \
		"$(printf '%s' "$1" | cut -c9)" "$(printf '%s' "$1" | cut -c10)" \
		"$(printf '%s' "$1" | cut -c11)" "$(printf '%s' "$1" | cut -c12)"
}

# Do NOT overwrite $ACTION, which base.sh sets to $1 for http_response callback
ARG1=""
ARG2=""
case "$1" in
	''|*[!0-9]*)
		CMD="$1"
		ARG1="$2"
		ARG2="$3"
		;;
	*)
		CMD="$2"
		ARG1="$3"
		ARG2="$4"
		;;
esac

norm_mac() {
	printf '%s' "$1" | tr -d ': \r\n\t-' | tr 'a-f' 'A-F'
}

is_valid_mac() {
	printf '%s' "$1" | grep -Eq '^[0-9A-F]{12}$'
}

# 按请求隔离临时输出文件名，优先使用独立进程位置参数避免并发覆盖共享 dbus 键
consume_req_suffix() {
	local raw clean
	raw="$ARG1"
	if [ -z "$raw" ]; then
		raw=$(dbus get iconhub_req_id 2>/dev/null)
		[ -n "$raw" ] && dbus remove iconhub_req_id >/dev/null 2>&1 || true
	fi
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
	local lan_if lan_ip lan_mask sw_mode wan_ifs wan_gws w_if w_gw
	suf=$(consume_req_suffix)
	tmp_custom="/tmp/iconhub_custom_$$.tmp"
	tmp_static="/tmp/iconhub_static_$$.tmp"
	tmp_icons="/tmp/iconhub_icons_$$.tmp"
	tmp_wl="/tmp/iconhub_wl_$$.tmp"
	tmp_out="${UPLOAD_DIR}/.iconhub_clients_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_clients${suf}.txt"

	lan_if=$(nvram get lan_ifname 2>/dev/null | tr -d ' \r\n\t')
	[ -n "$lan_if" ] || lan_if="br0"
	lan_ip=$(nvram get lan_ipaddr 2>/dev/null | tr -d ' \r\n\t')
	lan_mask=$(nvram get lan_netmask 2>/dev/null | tr -d ' \r\n\t')
	[ -n "$lan_mask" ] || lan_mask="255.255.255.0"
	sw_mode=$(nvram get sw_mode 2>/dev/null | tr -d ' \r\n\t')
	[ -n "$sw_mode" ] || sw_mode="1"

	wan_ifs=""
	for w_if in \
		"$(nvram get wan0_ifname 2>/dev/null | tr -d ' \r\n\t')" \
		"$(nvram get wan1_ifname 2>/dev/null | tr -d ' \r\n\t')" \
		"$(nvram get wan0_gw_ifname 2>/dev/null | tr -d ' \r\n\t')" \
		"$(nvram get wan1_gw_ifname 2>/dev/null | tr -d ' \r\n\t')"; do
		[ -n "$w_if" ] && wan_ifs="${wan_ifs:+$wan_ifs }$w_if"
	done

	wan_gws=""
	for w_gw in \
		"$(nvram get wan0_gateway 2>/dev/null | tr -d ' \r\n\t')" \
		"$(nvram get wan1_gateway 2>/dev/null | tr -d ' \r\n\t')"; do
		[ -n "$w_gw" ] && [ "$w_gw" != "0.0.0.0" ] && wan_gws="${wan_gws:+$wan_gws }$w_gw"
	done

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
		-v leases_path="$LEASES_FILE" -v arp_path="$ARP_FILE" -v wl_path="$tmp_wl" \
		-v lan_if="$lan_if" -v lan_ip="$lan_ip" -v lan_mask="$lan_mask" \
		-v sw_mode="$sw_mode" -v wan_ifs="$wan_ifs" -v wan_gws="$wan_gws" '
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
	function bit_and8(a, b,    res, bit, va, vb) {
		res = 0; bit = 1
		while (bit <= 128) {
			va = int(a / bit) % 2
			vb = int(b / bit) % 2
			if (va == 1 && vb == 1) res += bit
			bit *= 2
		}
		return res
	}
	function parse_ip(s, arr,    i, n) {
		if (s !~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) return 0
		n = split(s, arr, ".")
		if (n != 4) return 0
		for (i = 1; i <= 4; i++) {
			arr[i] += 0
			if (arr[i] < 0 || arr[i] > 255) return 0
		}
		return 1
	}
	function in_lan_subnet(ip,    oip, i) {
		if (!has_lan_net) return 1
		if (!parse_ip(ip, oip)) return 0
		for (i = 1; i <= 4; i++) {
			if (bit_and8(oip[i], mask_oct[i]) != bit_and8(lan_oct[i], mask_oct[i])) return 0
		}
		return 1
	}
	BEGIN {
		n_wi = split(wan_ifs, wi_arr, /[ \t]+/)
		for (i = 1; i <= n_wi; i++) {
			if (wi_arr[i] != "") wan_if_set[wi_arr[i]] = 1
		}
		n_wg = split(wan_gws, wg_arr, /[ \t]+/)
		for (i = 1; i <= n_wg; i++) {
			if (wg_arr[i] != "") wan_gw_set[wg_arr[i]] = 1
		}
		has_lan_net = (lan_ip != "" && parse_ip(lan_ip, lan_oct) && parse_ip(lan_mask, mask_oct)) ? 1 : 0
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
					is_static[m] = 1
					static_ip[m] = sip
					if (n_p >= 4) {
						st_hn = clean_str(parts[4])
						if (st_hn != "" && st_hn != "*") lease_name[m] = st_hn
					}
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

		# 过滤 WAN 口/光猫/网关及主路由模式下的跨网段透传 ARP，保留 LAN 与 SDN 网桥客户端
		line_no = 0
		while ((getline line < arp_path) > 0) {
			line_no++
			if (line_no == 1) continue
			sub(/^[ \t]+/, "", line)
			n_a = split(line, f, /[ \t]+/)
			if (n_a >= 6) {
				ip = f[1]
				dev = f[6]
				if (dev in wan_if_set) continue
				if (dev != lan_if && dev !~ /^br[0-9]+$/) continue
				if (ip in wan_gw_set) continue
				if (sw_mode == "1" && dev == lan_if && has_lan_net && ip != "" && ip != "0.0.0.0" && !in_lan_subnet(ip)) continue
				m = norm(f[4])
				if (m != "" && m != "000000000000") {
					macs[m] = 1
					if (ip != "" && ip != "0.0.0.0") ip_map[m] = ip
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
			st = (is_static[m] == 1) ? 1 : 0
			sip_out = (static_ip[m] != "") ? static_ip[m] : "-"
			hn_out = (lease_name[m] != "") ? lease_name[m] : "-"
			printf "%s|%s|%d|%d|%d|%s|%s|%s\n", m, ip, on, ic, st, sip_out, hn_out, nm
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
	raw_mac="$ARG2"
	if [ -z "$raw_mac" ]; then
		raw_mac=$(dbus get iconhub_target_mac 2>/dev/null)
		dbus remove iconhub_target_mac >/dev/null 2>&1 || true
	fi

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
	rm -f "${USERICON_DIR}/usericon_md5.json" || {
		http_response "ERR:RESET_INDEX_FAILED"
		return
	}
	http_response "OK"
}

get_lan_info() {
	local lan_ip lan_mask dhcp_sx sw_mode
	lan_ip=$(nvram get lan_ipaddr 2>/dev/null | tr -d ' \r\n\t')
	lan_mask=$(nvram get lan_netmask 2>/dev/null | tr -d ' \r\n\t')
	dhcp_sx=$(nvram get dhcp_static_x 2>/dev/null | tr -d ' \r\n\t')
	sw_mode=$(nvram get sw_mode 2>/dev/null | tr -d ' \r\n\t')
	[ -n "$lan_ip" ] || lan_ip="-"
	[ -n "$lan_mask" ] || lan_mask="255.255.255.0"
	[ -n "$dhcp_sx" ] || dhcp_sx="0"
	[ -n "$sw_mode" ] || sw_mode="1"
	http_response "${lan_ip}|${lan_mask}|${dhcp_sx}|${sw_mode}"
}

prepare_client_meta() {
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	local suf raw_mac mac mac_c name_set name_b64 dhcp_mode dhcp_ip
	local new_name="" name_len lan_ip lan_mask sw_mode cur_sx
	local tmp_custom tmp_static tmp_c_new tmp_s_new tmp_out dst_out
	local custom_changed=0 dhcp_changed=0 next_sx="0" rc_err=""
	local custom_b64="" dhcp_b64=""

	suf=$(consume_req_suffix)
	raw_mac="$ARG2"
	if [ -z "$raw_mac" ]; then
		raw_mac=$(dbus get iconhub_target_mac 2>/dev/null)
		dbus remove iconhub_target_mac >/dev/null 2>&1 || true
	fi
	name_set=$(dbus get iconhub_edit_name_set 2>/dev/null | tr -d ' \r\n\t')
	name_b64=$(dbus get iconhub_edit_name_b64 2>/dev/null | tr -d ' \r\n\t')
	dhcp_mode=$(dbus get iconhub_edit_dhcp_mode 2>/dev/null | tr -d ' \r\n\t')
	dhcp_ip=$(dbus get iconhub_edit_dhcp_ip 2>/dev/null | tr -d ' \r\n\t')

	dbus remove iconhub_edit_name_set >/dev/null 2>&1 || true
	dbus remove iconhub_edit_name_b64 >/dev/null 2>&1 || true
	dbus remove iconhub_edit_dhcp_mode >/dev/null 2>&1 || true
	dbus remove iconhub_edit_dhcp_ip >/dev/null 2>&1 || true

	mac=$(norm_mac "$raw_mac")
	if ! is_valid_mac "$mac"; then
		http_response "ERR:INVALID_MAC"
		return
	fi
	mac_c=$(colon_mac "$mac")

	if [ "$name_set" = "1" ]; then
		if [ -n "$name_b64" ]; then
			new_name=$(printf '%s' "$name_b64" | b64_decode | tr '\r\n\t' '   ' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
		fi
		if printf '%s' "$new_name" | grep -Eq '[<>"'\''\\;|]'; then
			http_response "ERR:INVALID_NAME_CHAR"
			return
		fi
		name_len=$(printf '%s' "$new_name" | wc -c | tr -d ' ')
		if [ "$name_len" -gt 32 ]; then
			http_response "ERR:NAME_TOO_LONG"
			return
		fi
	fi

	case "$dhcp_mode" in
		bind|unbind|keep) ;;
		*) dhcp_mode="keep" ;;
	esac

	lan_ip=$(nvram get lan_ipaddr 2>/dev/null | tr -d ' \r\n\t')
	lan_mask=$(nvram get lan_netmask 2>/dev/null | tr -d ' \r\n\t')
	sw_mode=$(nvram get sw_mode 2>/dev/null | tr -d ' \r\n\t')
	cur_sx=$(nvram get dhcp_static_x 2>/dev/null | tr -d ' \r\n\t')
	[ -n "$lan_mask" ] || lan_mask="255.255.255.0"
	[ -n "$cur_sx" ] || cur_sx="0"
	next_sx="$cur_sx"

	if [ "$dhcp_mode" != "keep" ] && [ "$sw_mode" != "1" ]; then
		http_response "ERR:NOT_ROUTER_MODE"
		return
	fi
	if [ "$dhcp_mode" = "bind" ]; then
		rc_err=$(awk -v ip="$dhcp_ip" -v lip="$lan_ip" -v lmask="$lan_mask" '
		function bit_and8(a, b,    res, bit, va, vb) {
			res = 0; bit = 1
			while (bit <= 128) {
				va = int(a / bit) % 2
				vb = int(b / bit) % 2
				if (va == 1 && vb == 1) res += bit
				bit *= 2
			}
			return res
		}
		function parse_ip(s, arr,    i, n) {
			if (s !~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) return 0
			n = split(s, arr, ".")
			if (n != 4) return 0
			for (i = 1; i <= 4; i++) {
				arr[i] += 0
				if (arr[i] < 0 || arr[i] > 255) return 0
			}
			return 1
		}
		BEGIN {
			if (!parse_ip(ip, oip) || oip[1] == 0 || oip[1] == 127 || oip[1] >= 224) {
				print "ERR:INVALID_IP"; exit
			}
			if (!parse_ip(lip, olip) || !parse_ip(lmask, omask)) {
				print "OK"; exit
			}
			if (ip == lip) {
				print "ERR:IP_IS_GATEWAY"; exit
			}
			same_net = 1; is_net = 1; is_bcast = 1
			for (i = 1; i <= 4; i++) {
				nv = bit_and8(olip[i], omask[i])
				iv = bit_and8(oip[i], omask[i])
				bv = nv + (255 - omask[i])
				if (iv != nv) same_net = 0
				if (oip[i] != nv) is_net = 0
				if (oip[i] != bv) is_bcast = 0
			}
			if (!same_net) {
				print "ERR:IP_OUT_OF_SUBNET"; exit
			}
			if (is_net || is_bcast) {
				print "ERR:IP_IS_GATEWAY"; exit
			}
			print "OK"
		}')
		if [ "$rc_err" != "OK" ]; then
			http_response "${rc_err:-ERR:INVALID_IP}"
			return
		fi
	fi

	tmp_custom="/tmp/iconhub_m_custom_$$.tmp"
	tmp_c_new="/tmp/iconhub_m_cnew_$$.tmp"
	tmp_static="/tmp/iconhub_m_static_$$.tmp"
	tmp_s_new="/tmp/iconhub_m_snew_$$.tmp"
	tmp_out="${UPLOAD_DIR}/.iconhub_meta_$$.tmp"
	dst_out="${UPLOAD_DIR}/iconhub_meta${suf}.txt"

	if [ "$name_set" = "1" ]; then
		nvram get custom_clientlist > "$tmp_custom" || { http_response "ERR:READ_CLIENTS_FAILED"; return; }
		awk -v target_mac="$mac" -v mac_c="$mac_c" -v new_name="$new_name" '
		function norm(m,    s) {
			s = toupper(m)
			gsub(/[^0-9A-F]/, "", s)
			return (length(s) == 12) ? s : ""
		}
		BEGIN {
			raw = ""
			while ((getline line < ARGV[1]) > 0) raw = raw line
			close(ARGV[1])
			n = split(raw, recs, "<")
			out = ""
			found = 0
			for (i = 1; i <= n; i++) {
				if (recs[i] == "") continue
				np = split(recs[i], p, ">")
				m = (np >= 2) ? norm(p[2]) : ""
				if (m == target_mac) {
					found = 1
					if (new_name == "") continue
					rec = new_name ">" mac_c
					for (j = 3; j <= np; j++) rec = rec ">" p[j]
					if (np < 3) rec = rec ">0>0>>"
					out = out "<" rec
				} else {
					out = out "<" recs[i]
				}
			}
			if (!found && new_name != "") {
				out = out "<" new_name ">" mac_c ">0>0>>"
			}
			printf "%s", out
		}' "$tmp_custom" > "$tmp_c_new" || {
			rm -f "$tmp_custom" "$tmp_c_new"
			http_response "ERR:CLIENT_BUILD_FAILED"
			return
		}
		if [ "$(cat "$tmp_custom" 2>/dev/null)" != "$(cat "$tmp_c_new" 2>/dev/null)" ]; then
			custom_changed=1
		fi
		custom_b64=$(b64_encode < "$tmp_c_new")
	fi

	if [ "$dhcp_mode" = "bind" ] || [ "$dhcp_mode" = "unbind" ]; then
		nvram get dhcp_staticlist > "$tmp_static" || { rm -f "$tmp_custom" "$tmp_c_new" "$tmp_static"; http_response "ERR:READ_DHCP_FAILED"; return; }
		rc_err=$(awk -v target_mac="$mac" -v mac_c="$mac_c" -v mode="$dhcp_mode" -v new_ip="$dhcp_ip" -v out_path="$tmp_s_new" '
		function norm(m,    s) {
			s = toupper(m)
			gsub(/[^0-9A-F]/, "", s)
			return (length(s) == 12) ? s : ""
		}
		BEGIN {
			raw = ""
			while ((getline line < ARGV[1]) > 0) raw = raw line
			close(ARGV[1])
			n = split(raw, recs, "<")
			out = ""
			suffix = ">>"
			for (i = 1; i <= n; i++) {
				if (recs[i] == "") continue
				np = split(recs[i], p, ">")
				m = (np >= 1) ? norm(p[1]) : ""
				rip = (np >= 2) ? p[2] : ""
				gsub(/^ +| +$/, "", rip)
				if (mode == "bind" && m != "" && m != target_mac && rip == new_ip) {
					printf "ERR:IP_CONFLICT:%s", p[1]
					exit
				}
				if (m == target_mac) {
					# 保留固件扩展字段及空字段原有顺序。
					suffix = ""
					for (j = 3; j <= np || j <= 4; j++) suffix = suffix ">" p[j]
					continue
				}
				out = out "<" recs[i]
			}
			if (mode == "bind") {
				out = out "<" mac_c ">" new_ip suffix
			}
			printf "%s", out > out_path
			close(out_path)
			printf "OK"
		}' "$tmp_static")

		if [ "$rc_err" != "OK" ] || [ ! -f "$tmp_s_new" ]; then
			[ "$rc_err" != "OK" ] || rc_err="ERR:DHCP_BUILD_FAILED"
			rm -f "$tmp_custom" "$tmp_c_new" "$tmp_static" "$tmp_s_new"
			http_response "${rc_err:-ERR:DHCP_BUILD_FAILED}"
			return
		fi

		if [ "$dhcp_mode" = "bind" ]; then
			next_sx="1"
		fi
		if [ "$(cat "$tmp_static" 2>/dev/null)" != "$(cat "$tmp_s_new" 2>/dev/null)" ] || [ "$next_sx" != "$cur_sx" ]; then
			dhcp_changed=1
		fi
		dhcp_b64=$(b64_encode < "$tmp_s_new")
	fi

	rm -f "$tmp_custom" "$tmp_c_new" "$tmp_static" "$tmp_s_new"

	{
		printf 'CUSTOM_CHANGED=%s\n' "$custom_changed"
		printf 'CUSTOM_LIST_B64=%s\n' "$custom_b64"
		printf 'DHCP_CHANGED=%s\n' "$dhcp_changed"
		printf 'DHCP_STATIC_X=%s\n' "$next_sx"
		printf 'DHCP_LIST_B64=%s\n' "$dhcp_b64"
	} > "$tmp_out"

	if mv -f "$tmp_out" "$dst_out"; then
		prune_temp_files
		http_response "OK"
	else
		rm -f "$tmp_out"
		http_response "ERR:WRITE_META_TEMP_FAILED"
	fi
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

# 路由器只中转内置 HTTPS 源的静态图库文件，自定义镜像由浏览器访问。
proxy_fetch() (
	mkdir -p "$UPLOAD_DIR" || {
		http_response "ERR:MKDIR_UPLOAD_FAILED"
		return
	}

	# 子 shell 退出时 BusyBox 已释放 local 变量，清理钩子需要保留 work 和 tmp_out。
	suf=$(consume_req_suffix)
	alternate=""
	url=$(dbus get iconhub_proxy_url 2>/dev/null | tr -d '\r\n')
	dbus remove iconhub_proxy_url >/dev/null 2>&1 || true

	# 分开校验来源、仓库路径和资源类型，禁止端口、认证信息及路径回退。
	case "$url" in
		https://raw.githubusercontent.com/*) path=${url#https://raw.githubusercontent.com/} ;;
		https://ghfast.top/https://raw.githubusercontent.com/*|https://gh-proxy.com/https://raw.githubusercontent.com/*)
			path=${url#*raw.githubusercontent.com/} ;;
		https://fastly.jsdelivr.net/gh/*|https://gcore.jsdelivr.net/gh/*|https://cdn.jsdelivr.net/gh/*)
			spec=${url#*/gh/}
			printf '%s' "$spec" | LC_ALL=C grep -Eq '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+@[^@]+$' || {
				http_response "ERR:INVALID_URL"
				return
			}
			path=${spec%@*}/${spec#*@}
			case "$url" in
				https://gcore.jsdelivr.net/*) alternate="https://fastly.jsdelivr.net/gh/$spec" ;;
				*) alternate="https://gcore.jsdelivr.net/gh/$spec" ;;
			esac ;;
		*) http_response "ERR:INVALID_URL"; return ;;
	esac
	if ! printf '%s' "$path" | LC_ALL=C grep -Eq '^([A-Za-z0-9_.-]+/){3,}dist/(icons\.json|thumbs/[A-Za-z0-9_.-]+\.(png|jpg|jpeg|webp))$'; then
		http_response "ERR:INVALID_URL"
		return
	fi
	case "$url" in
		*/../*|*/./*) http_response "ERR:INVALID_URL"; return ;;
		*/dist/icons.json) limit=4194304 ;;
		*) limit=524288 ;;
	esac

	if ! which curl >/dev/null 2>&1; then
		http_response "ERR:NO_CURL"
		return
	fi

	work="/tmp/iconhub_fetch_$$"
	(umask 077; mkdir "$work") || { http_response "ERR:MKDIR_FAILED"; return; }
	tmp_out="$UPLOAD_DIR/.iconhub_proxy_$$.tmp"
	dst_out="$UPLOAD_DIR/iconhub_proxy$suf.txt"
	trap 'rm -f "$tmp_out" "$work/ok" "$work/response"; rmdir "$work"' EXIT

	# BusyBox 管道只返回最后一个命令的状态。分开记录 curl 结果和 HTTP 状态，
	# 即使没有 Content-Length 也限制落盘大小，不跟随跨站重定向。
	# 最多尝试 3 个内置 HTTPS 源（含国内反代 ghfast.top），总时长控制在前端 18 秒超时内。
	raw="https://raw.githubusercontent.com/$path"
	alternate=""
	alt2=""
	case "$url" in
		https://fastly.jsdelivr.net/*|https://gcore.jsdelivr.net/*|https://cdn.jsdelivr.net/*)
			alternate="https://ghfast.top/$raw"
			alt2="$raw"
			;;
		https://ghfast.top/*)
			alternate="https://gh-proxy.com/$raw"
			alt2="$raw"
			;;
		https://gh-proxy.com/*)
			alternate="https://ghfast.top/$raw"
			alt2="$raw"
			;;
		https://raw.githubusercontent.com/*)
			alternate="https://ghfast.top/$raw"
			alt2="https://gh-proxy.com/$raw"
			;;
	esac
	for source in "$url" "$alternate" "$alt2"; do
		[ -n "$source" ] || continue
		rm -f "$work/ok"
		(
			curl -q -g -fsS --proto '=https' --connect-timeout 3 --max-time 5 \
				-w '%{http_code}' "$source" 2>/dev/null && : > "$work/ok"
		) | head -c "$((limit + 4))" > "$work/response" || { http_response "ERR:FETCH_FAILED"; return; }
		sz=$(($(wc -c < "$work/response") - 3))
		if [ "$sz" -gt "$limit" ]; then
			http_response "ERR:RESPONSE_TOO_LARGE"
			return
		fi
		if [ -f "$work/ok" ] && [ "$sz" -gt 0 ] && [ "$(tail -c 3 "$work/response")" = 200 ]; then
			break
		fi
		sz=0
	done
	if [ "$sz" -eq 0 ]; then
		http_response "ERR:FETCH_FAILED"
		return
	fi

	head -c "$sz" "$work/response" | b64_encode > "$tmp_out"
	if [ "$(wc -c < "$tmp_out")" -ne "$(((sz + 2) / 3 * 4))" ]; then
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
)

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
	get_lan_info)
		get_lan_info
		;;
	prepare_client_meta)
		prepare_client_meta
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
