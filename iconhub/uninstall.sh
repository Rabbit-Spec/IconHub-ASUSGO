#!/bin/sh

export KSROOT=/koolshare
export PATH="/koolshare/bin:/usr/bin:/sbin:/bin:/usr/sbin:$PATH"
[ -f "$KSROOT/scripts/base.sh" ] && . "$KSROOT/scripts/base.sh" >/dev/null 2>&1 || true

# 保留 /jffs/usericon/，避免卸载插件时清空用户已绑定的设备图标
rm -f /koolshare/iconhub/version
rmdir /koolshare/iconhub >/dev/null 2>&1
rm -f /koolshare/scripts/iconhub_api.sh >/dev/null 2>&1
rm -f /koolshare/scripts/uninstall_iconhub.sh >/dev/null 2>&1
rm -f /koolshare/webs/Module_iconhub.asp >/dev/null 2>&1
rm -f /koolshare/res/icon-iconhub.png >/dev/null 2>&1
rm -f /tmp/upload/iconhub_*.txt /tmp/upload/.iconhub_*.tmp >/dev/null 2>&1

datas=$(dbus list iconhub_ | cut -d "=" -f 1)
for data in $datas; do
	dbus remove "$data"
done

dbus remove softcenter_module_iconhub_name
dbus remove softcenter_module_iconhub_install
dbus remove softcenter_module_iconhub_version
dbus remove softcenter_module_iconhub_title
dbus remove softcenter_module_iconhub_description
