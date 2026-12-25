{
    "module": "iconhub",
    "version": "0.1.1",
    "title": "图标补完计划",
    "description": "在线浏览并一键补全华硕路由器与手机 App 客户端自定义图标",
    "author": "Rabbit-Spec",
    "home_url": "Module_iconhub.asp",
    "platforms": [
        "hnd",
        "mtk",
        "qca",
        "ipq32",
        "ipq64"
    ],
    "tags": "工具",
    "link": "https://github.com/Rabbit-Spec/IconHub-ASUSGO",
    "changelog": "修复 dist/icons.json 命中 7 天浏览器强缓存导致缩略图大面积变灰占位的问题，新增多源回退与自动自愈（保留当前分类与网格）；移除展示图多余 crossorigin；改用进程独立参数传递 reqId/targetMac 消除并发 dbus 踩踏；应用图标沿用预览图成功镜像并在后端中转增加 ghfast.top 兜底；修复 sessionStorage 切源爆配额与首次选自定义前缀误刷新；锁定编辑弹窗目标 MAC、优化设备列表刷新头像复用与切换性能，补齐新增品牌及品类推荐词表；界面标题改为 IconHub 图标补完计划并支持点击版本号跳转更新日志。",
    "build_date": "2026-12-25_13:44:45",
    "md5": "875d09dd273ebee42e8bba0d38301ab3"
}
