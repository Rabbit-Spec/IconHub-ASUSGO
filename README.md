<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/readme-icon-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="docs/readme-icon-light.png" />
    <img src="docs/readme-icon-light.png" width="110" height="110" alt="图标补完计划 Icon" />
  </picture>
  <h1>图标补完计划 (IconHub)</h1>
  <p><strong>在线浏览并一键补全华硕路由器与手机 App 客户端自定义图标</strong></p>

  <p><a href="https://github.com/Rabbit-Spec/IconHub-ASUSGO/releases"><img src="https://img.shields.io/github/v/release/Rabbit-Spec/IconHub-ASUSGO?label=Version&color=00B4D8&style=flat-square" alt="Version" /></a> <img src="https://img.shields.io/badge/Platform-KoolCenter%20hnd%20%7C%20mtk%20%7C%20qca%20%7C%20ipq32%20%7C%20ipq64-7209B7?style=flat-square" alt="Platform" /> <img src="https://img.shields.io/badge/Icons-3880%2B-0EA5E9?style=flat-square" alt="Icons" /> <img src="https://img.shields.io/badge/License-GPL--3.0-2EC4B6?style=flat-square" alt="License: GPL-3.0" /> <a href="https://space.bilibili.com/7135720"><img src="https://img.shields.io/badge/Bilibili-汤圆__Lyric-FB7299?style=flat-square" alt="Bilibili" /></a></p>

  <p><strong>简体中文</strong> · <a href="README_EN.md">English</a></p>
</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/banner-dark.jpg" />
    <source media="(prefers-color-scheme: light)" srcset="docs/banner-light.jpg" />
    <img src="docs/banner-light.jpg" width="860" alt="图标补完计划 Banner" />
  </picture>
</p>

---

## 背景与实现机制

华硕路由器固件将客户端自定义头像写在 `/jffs/usericon/<MAC>.log` 中，格式为单行 Base64 Data URI。原生「网络地图」自带的预置图标偏重 PC 与主机，缺少国内常见的米家 IoT 家电、扫拖机器人、NAS 和主流数码型号。局域网接入五六十台以上设备时，逐台在本地找图、去底裁切并手动上传耗时很高。

本插件前端接入图库仓库 [Rabbit-Spec/ASUS_Router_Icon](https://github.com/Rabbit-Spec/ASUS_Router_Icon) 的 `dist/icons.json` 与 `128x128` 缩略图目录，目前索引收录超过 3,880 张设备图标，涵盖 19 个主分类与 72 个二级细分目录（Apple、小米、华为、OPPO、vivo、三星及三星 IoT、Google、微软、NAS 与主流智能家居等），支持中文、英文、全拼与拼音首字母组合检索。考虑到部分路由器所在宽带未配置代理，插件内置 jsDelivr（Fastly / Gcore / 默认）、`ghfast.top`、`gh-proxy.com`、GitHub Raw 直连以及自定义前缀，默认「自动选择」会按顺序探测节点并把索引缓存至浏览器 `sessionStorage` 30 分钟；浏览器直连遇到跨域限制或网络拦截时，由后端 `iconhub_api.sh` 的 `proxy_fetch` 走路由器 `curl` 代拉图片并传回浏览器完成编码。

针对此前第三方工具常见的「Web 后台图标已改、ASUS Router 手机 App 依然显示默认图」以及「`/jffs` 分区剩余空间吃紧」两个工程问题，插件在写入路径与图像编码上做了专门取舍。写盘与恢复默认直接向固件原生 `/applyapp.cgi` 提交 `custom_usericon`（格式为 `<MAC>><dataUri>` 或 `<MAC>>noupload`），交给路由器自身的 `httpd` `handle_upload_icon()` 函数完成 `.log` 落盘、使用 `libjson-c` 增量维护 `/jffs/usericon/usericon_md5.json` 并调用 `sync_profile_update_time(3)` 刷新 NVRAM 中的 `usericon_update_time`，避免 Shell 手工拼接 JSON 导致 App 全量索引错乱。图像编码阶段由 `encodeImageElementToDataUri()` 探测 Canvas 的 Alpha 通道：带透明像素的 Logo 保留 `image/png`，而 `#F3F3F5` 浅灰实心底的实物图会自动以 `0.88` 质量输出为 `image/jpeg`，单张体积由 30KB 以上降至 `4KB~8KB`，既减少 JFFS 写入开销也避开 64KB 单图限制导致的分辨率降级。设备读取方面，`iconhub_api.sh` 合并 `/proc/net/arp`、`dnsmasq.leases`、`dhcp_staticlist`、`custom_clientlist` 与无线 `wl assoclist` 识别休眠无线客户端，并通过 `get_all_client_icons` 一次性打包读取 `/jffs/usericon/*.log`，将数十台已设图标设备的预览加载从串行 `2N` 次 HTTP 请求压缩为 2 次请求。

---

## 安装与卸载

### 支持平台

| 项目 | 说明 |
| :--- | :--- |
| 目标平台 | 纯脚本插件，通吃 `hnd`、`mtk`、`qca`、`ipq32`、`ipq64` 五个平台，无需任何额外二进制依赖 |
| 系统依赖 | 仅调用固件原生 `/bin/sh`、`awk`、`curl`、`wl`、`nvram` 与软件中心 `dbus` |

### 离线安装与卸载

1. 前往 [Releases](https://github.com/Rabbit-Spec/IconHub-ASUSGO/releases) 下载最新离线安装包 `iconhub.tar.gz`。
2. 登录路由器后台，进入 **软件中心 → 离线安装**，选择 `iconhub.tar.gz` 上传安装。
3. 卸载可在软件中心已安装列表中直接操作，或在 SSH 中执行 `/koolshare/scripts/uninstall_iconhub.sh`。卸载过程会清理插件脚本、前端页面与 `/tmp/upload/` 临时文件，同时保留 `/jffs/usericon/` 中已设置的设备图标数据不丢失。

---

## 使用说明

图库默认由浏览器加载。使用路由器中转时，仅允许内置 HTTPS 源的图库索引（上限 4 MiB）和缩略图（上限 512 KiB）。自定义镜像仅用于浏览器，若需路由器中转则使用同一仓库的 GitHub 原站。

进入软件中心打开 **图标补完计划** 后，左侧列表按 IPv4 地址数值升序排列路由器设备（`/proc/net/arp` 解析自动过滤 WAN 口光猫及跨网段透传条目），顶部提供搜索框与 `全部 / 在线 / 已设 / 未设` 四态筛选。点击左侧任意设备后，右侧顶栏会吸顶显示当前目标设备与头像状态以防误触，点击「编辑设备」可直接修改设备名称（写入原厂 `custom_clientlist` 并保留既有 ROG 与手机 App 扩展字段）以及在主路由模式下配置或取消 DHCP 静态 IP 绑定（写入 `dhcp_staticlist` 并仅触发 `restart_dnsmasq` 平滑重载）；若设备名称或主机名包含品牌特征（如 `MacStudio`、`iPhone`、`roborock`、`mijia` 等），标题栏下方会自动弹出「猜你想用」快捷推荐条。

在右侧网格选中图标点击即可编码写入路由器；需要临时使用本地私人图片时，点击顶栏「上传本地图」，可在预览窗内勾选填充华硕原生 `#F3F3F5` 浅灰底并拖动 `60%~100%` 缩放比例后直接写入，无需先将单张图片推上 GitHub。替换或还原默认图标后，路由器 Web 后台立即生效；ASUS Router 手机 App 需在「设备」列表页下拉刷新以触发 `usericon_update_time` 与 MD5 索引校验（若旧固件曾经损坏过 `usericon_md5.json`，点击「仓库设置」中的「修复App索引」可一键重推全量设备索引）。

---

## 本地打包与上架元数据

插件源码置于 `iconhub/` 目录，使用 `koolshare/rogsoft` 官方 `build.py`（1.3.0）执行校验与打包：

```bash
git clone https://github.com/Rabbit-Spec/IconHub-ASUSGO.git
cd IconHub-ASUSGO

# 按 .valid 默认清单打包五平台通用离线包
python3 build.py

# 按指定平台单独构建上架格式离线包
python3 build.py --platform hnd
```

<details>
<summary>软件中心（koolshare/rogsoft）上架元数据参考</summary>

`modules.json` 条目：

```json
{
    "module": "iconhub",
    "branch": "main",
    "git_source": "https://github.com/Rabbit-Spec/IconHub-ASUSGO.git"
}
```

平台规则（纯脚本五平台通用，`schema: 2`）：

```json
{
  "schema": 2,
  "module": "iconhub",
  "common": {
    "include": ["install.sh", "uninstall.sh", "scripts", "webs", "res"]
  },
  "platforms": {
    "hnd": {},
    "mtk": {},
    "qca": {},
    "ipq32": {},
    "ipq64": {}
  }
}
```

</details>

---

## 作者与开源协议

- **作者**：[Rabbit-Spec](https://github.com/Rabbit-Spec)
- **Bilibili 频道**：[汤圆_Lyric](https://space.bilibili.com/7135720)
- **配套图标仓库**：[Rabbit-Spec/ASUS_Router_Icon](https://github.com/Rabbit-Spec/ASUS_Router_Icon)
- **关联项目**：[Rabbit-Spec/Portal-High-Bitrate-ASUSGO](https://github.com/Rabbit-Spec/Portal-High-Bitrate-ASUSGO) · [Rabbit-Spec/Portal-High-Bitrate-Docker](https://github.com/Rabbit-Spec/Portal-High-Bitrate-Docker) · [Rabbit-Spec/SysPulse-macOS](https://github.com/Rabbit-Spec/SysPulse-macOS)
- **开源协议**：本项目基于 GPL-3.0 协议开源，见 [LICENSE](LICENSE)。
