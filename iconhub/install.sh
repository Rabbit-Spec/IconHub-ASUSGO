#!/bin/sh

export KSROOT=/koolshare
export PATH="/koolshare/bin:/usr/bin:/sbin:/bin:/usr/sbin:$PATH"
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh" >/dev/null 2>&1 || true

ih_log() {
	echo "【$(TZ=CST-8 date '+%Y年%m月%d日 %H:%M:%S')】: $*"
}

DIR=$(cd "$(dirname "$0")" && pwd)
MODEL=""

dbus_nset() {
	local ret
	ret=$(dbus get "$1" 2>/dev/null)
	if [ -z "$ret" ]; then
		dbus set "$1=$2"
	fi
}

get_model() {
	local odmpid productid
	odmpid=$(nvram get odmpid 2>/dev/null)
	productid=$(nvram get productid 2>/dev/null)
	if [ -n "$odmpid" ]; then
		MODEL="$odmpid"
	elif [ -n "$productid" ]; then
		MODEL="$productid"
	else
		MODEL="Unknown"
	fi
}

platform_test() {
	if [ ! -d "/koolshare" ]; then
		ih_log "当前固件缺少 /koolshare 目录，退出安装！"
		exit 1
	fi
	if [ ! -x "/koolshare/bin/dbus" ] && [ ! -x "/usr/bin/dbus" ] && ! which dbus >/dev/null 2>&1; then
		ih_log "当前固件缺少 dbus 命令，退出安装！"
		exit 1
	fi
	if [ ! -f "$DIR/scripts/iconhub_api.sh" ] || [ ! -f "$DIR/webs/Module_iconhub.asp" ]; then
		ih_log "安装包不完整，退出安装！"
		exit 1
	fi
	ih_log "机型：${MODEL}，架构：$(uname -m 2>/dev/null)，内核：$(uname -r 2>/dev/null)"
}

install_now() {
	ih_log "清理旧版文件（保留 /jffs/usericon 已设置图标）..."
	rm -f /koolshare/scripts/iconhub_*.sh >/dev/null 2>&1
	rm -f /koolshare/scripts/uninstall_iconhub.sh >/dev/null 2>&1
	rm -f /koolshare/webs/Module_iconhub.asp >/dev/null 2>&1
	rm -f /koolshare/res/icon-iconhub.png >/dev/null 2>&1
	rm -f /koolshare/iconhub/version >/dev/null 2>&1

	mkdir -p /koolshare/iconhub \
		/koolshare/scripts \
		/koolshare/webs \
		/koolshare/res \
		/jffs/usericon || {
		ih_log "错误：创建插件目录失败！"
		exit 1
	}

	cp -f "$DIR/version" /koolshare/iconhub/version && \
	cp -f "$DIR/scripts/"* /koolshare/scripts/ && \
	cp -f "$DIR/uninstall.sh" /koolshare/scripts/uninstall_iconhub.sh && \
	cp -f "$DIR/webs/"* /koolshare/webs/ && \
	cp -f "$DIR/res/"* /koolshare/res/ || {
		ih_log "错误：复制插件文件失败！"
		exit 1
	}

	chmod 0755 /koolshare/scripts/iconhub_*.sh \
		/koolshare/scripts/uninstall_iconhub.sh
	chmod 0644 /koolshare/webs/Module_iconhub.asp \
		/koolshare/res/icon-iconhub.png

	dbus_nset iconhub_repo "Rabbit-Spec/ASUS_Router_Icon"
	dbus_nset iconhub_branch "main"
	dbus_nset iconhub_mirror "auto"
	dbus_nset iconhub_custom_mirror ""
	dbus_nset iconhub_icon_size "128"

	local cur_ver
	cur_ver=$(tr -d ' \r\n' < /koolshare/iconhub/version 2>/dev/null)
	[ -n "$cur_ver" ] || cur_ver="0.0.5"

	dbus set iconhub_version="$cur_ver" && \
	dbus set softcenter_module_iconhub_name="iconhub" && \
	dbus set softcenter_module_iconhub_install="1" && \
	dbus set softcenter_module_iconhub_version="$cur_ver" && \
	dbus set softcenter_module_iconhub_title="图标补完计划" && \
	dbus set softcenter_module_iconhub_description="在线浏览并一键补全华硕路由器与手机 App 客户端自定义图标" || {
		ih_log "错误：写入软件中心 dbus 元数据失败！"
		exit 1
	}

	ih_log "图标补完计划 (iconhub ${cur_ver}) 安装成功！"
	exit 0
}

get_model
platform_test
install_now
