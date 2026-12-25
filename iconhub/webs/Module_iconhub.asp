<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<meta http-equiv="Pragma" content="no-cache">
	<meta http-equiv="Expires" content="-1">
	<link rel="shortcut icon" href="/images/favicon.png">
	<link rel="icon" href="/images/favicon.png">
	<title>IconHub 图标补完计划</title>
	<link rel="stylesheet" type="text/css" href="/index_style.css">
	<link rel="stylesheet" type="text/css" href="/form_style.css">
	<link rel="stylesheet" type="text/css" href="/res/softcenter.css">
	<script type="text/javascript" src="/js/jquery.js"></script>
	<script type="text/javascript" src="/state.js"></script>
	<script type="text/javascript" src="/general.js"></script>
	<script type="text/javascript" src="/popup.js"></script>
	<script type="text/javascript" src="/help.js"></script>
	<script type="text/javascript" src="/res/softcenter.js"></script>
	<script type="text/javascript" src="/js/httpApi.js"></script>
	<style>
		/* 对齐 Module_tailscale.asp 的面板、控件和文字色。默认 ASUSWRT。 */
		.ih_wrap {
			--ih-accent: #4cb5ff;
			--ih-accent-border: rgba(76,181,255,.45);
			--ih-accent-soft: rgba(37,128,232,.18);
			--ih-link: #86d0ff;
			--ih-primary: #1b6f8a;
			--ih-primary-border: #2992b3;
			--ih-primary-hover: #2383a1;
			--ih-bg-card: rgba(0,0,0,.22);
			--ih-bg-head: rgba(255,255,255,.045);
			--ih-bg-sub: rgba(0,0,0,.28);
			--ih-bg-input: rgba(15,22,26,.68);
			--ih-bg-chip: rgba(255,255,255,.05);
			--ih-bg-modal: #263238;
			--ih-border: rgba(255,255,255,.14);
			--ih-border-strong: rgba(255,255,255,.20);
			--ih-text: #f0f4f8;
			--ih-text-strong: #f8fafc;
			--ih-text-muted: #c5d3da;
			--ih-ok: #77e7a9;
			--ih-btn-bg: rgba(255,255,255,.07);
			--ih-shadow: 0 2px 10px rgba(0,0,0,.18);
			--ih-radius: 8px;
			--ih-radius-sm: 5px;
			--ih-radius-pill: 999px;
			--ih-thumb: rgba(255,255,255,.25);
			width: 100%; max-width: 960px; margin: 0 auto;
			padding: 10px 10px 14px; box-sizing: border-box;
			color: var(--ih-text);
		}

		/* 保留固件背景图，插件外框以阴影描边，不改变表格尺寸。 */
		#app[skin=ROG].ih_dark {
			background-color: #0b070e;
			--ih-panel: rgba(18,18,22,.90);
			--ih-panel-edge: rgba(255,255,255,.08);
		}
		#app[skin=TUF].ih_dark {
			background-color: #0e0e10;
			--ih-panel: rgba(22,22,24,.92);
			--ih-panel-edge: rgba(255,158,27,.22);
		}
		#app[skin=TS].ih_dark, #app[skin=TX].ih_dark {
			background-color: #060c10;
			--ih-panel: rgba(11,17,20,.91);
			--ih-panel-edge: rgba(46,217,195,.24);
		}
		#app.ih_dark #FormTitle > tbody > tr > td {
			background: var(--ih-panel, #4d595d) !important;
			box-shadow: inset 0 0 0 1px var(--ih-panel-edge, transparent);
		}
		#app[skin=ROG] .ih_wrap:not(.ih_light) {
			--ih-accent: #ff3535;
			--ih-accent-border: rgba(255,53,53,.48);
			--ih-accent-soft: rgba(255,53,53,.12);
			--ih-link: #ff959f;
			--ih-primary: #9e1b24;
			--ih-primary-border: #cf2a36;
			--ih-primary-hover: #b9202b;
			--ih-bg-card: rgba(255,255,255,.06);
			--ih-bg-head: rgba(0,0,0,.16);
			--ih-bg-sub: rgba(0,0,0,.36);
			--ih-bg-input: rgba(12,12,15,.85);
			--ih-bg-modal: #18181c;
			--ih-border: rgba(255,255,255,.12);
			--ih-border-strong: rgba(255,255,255,.18);
			--ih-text: #f2f2f2;
			--ih-text-strong: #fff;
			--ih-text-muted: #c1c1c9;
			--ih-ok: #52dfae;
			--ih-shadow: 0 2px 12px rgba(0,0,0,.35);
			--ih-corner: rgba(255,255,255,.75);
			--ih-radius: 0px;
			--ih-radius-sm: 2px;
			--ih-radius-pill: 2px;
		}
		#app[skin=TUF] .ih_wrap:not(.ih_light) {
			--ih-accent: #ff9e1b;
			--ih-accent-border: rgba(255,158,27,.50);
			--ih-accent-soft: rgba(255,158,27,.14);
			--ih-link: #ffbf64;
			--ih-primary: #90600e;
			--ih-primary-border: #ff9e1b;
			--ih-primary-hover: #a16b0f;
			--ih-bg-card: rgba(84,86,90,.22);
			--ih-bg-head: rgba(28,28,29,.86);
			--ih-bg-sub: rgba(0,0,0,.24);
			--ih-bg-input: rgba(18,18,20,.90);
			--ih-bg-modal: #1c1c1d;
			--ih-border: rgba(255,255,255,.12);
			--ih-border-strong: rgba(255,255,255,.18);
			--ih-text: #ebebeb;
			--ih-text-strong: #fff;
			--ih-text-muted: #c6c6cb;
			--ih-ok: #6edfc2;
			--ih-shadow: 0 2px 12px rgba(0,0,0,.36);
			--ih-corner: var(--ih-accent);
			--ih-radius: 0px;
			--ih-radius-sm: 2px;
			--ih-radius-pill: 2px;
		}
		#app[skin=TS] .ih_wrap:not(.ih_light),
		#app[skin=TX] .ih_wrap:not(.ih_light) {
			--ih-accent: #2ed9c3;
			--ih-accent-border: rgba(46,217,195,.45);
			--ih-accent-soft: rgba(46,217,195,.14);
			--ih-link: #62e4d5;
			--ih-primary: #10776b;
			--ih-primary-border: #2ed9c3;
			--ih-primary-hover: #128376;
			--ih-bg-card: rgba(0,0,0,.32);
			--ih-bg-head: rgba(46,217,195,.045);
			--ih-bg-sub: rgba(0,0,0,.44);
			--ih-bg-input: rgba(10,14,18,.82);
			--ih-bg-modal: #131a20;
			--ih-border: rgba(46,217,195,.24);
			--ih-border-strong: rgba(46,217,195,.30);
			--ih-text: #eef6f7;
			--ih-text-strong: #f5fbfb;
			--ih-text-muted: #b0c7ca;
			--ih-ok: #56e4b4;
			--ih-shadow: 0 2px 12px rgba(0,0,0,.30);
			--ih-radius: 4px;
			--ih-radius-sm: 3px;
		}
		.ih_wrap.ih_light {
			--ih-accent: #006ce1;
			--ih-accent-border: rgba(0,108,225,.36);
			--ih-accent-soft: rgba(0,108,225,.10);
			--ih-link: #0757a6;
			--ih-primary: #006ce1;
			--ih-primary-border: #0058b8;
			--ih-primary-hover: #0058b8;
			--ih-bg-card: #fff;
			--ih-bg-head: #f5f7fa;
			--ih-bg-sub: #f8fafc;
			--ih-bg-input: #fff;
			--ih-bg-chip: #f1f5f9;
			--ih-bg-modal: #fff;
			--ih-border: #dcdcdc;
			--ih-border-strong: #cbd5e1;
			--ih-text: #1e293b;
			--ih-text-strong: #0f172a;
			--ih-text-muted: #526273;
			--ih-ok: #137344;
			--ih-btn-bg: rgba(15,23,42,.05);
			--ih-shadow: 0 2px 10px rgba(15,23,42,.06);
			--ih-thumb: rgba(15,23,42,.28);
		}
		.ih_wrap.ih_light .ih_status_warn { color: #92400e; }
		.ih_wrap.ih_light .ih_status_err { color: #b91c1c; }
		/* 隔离软件中心 .FormTitle b 和 #app[skin] .active 的全局配色。 */
		#app .ih_wrap b { color: inherit; font-weight: 600; }
		.ih_wrap .ih_modal { max-height: calc(100vh - 32px); overflow-y: auto; }
		.ih_wrap .ih_modal_foot { flex-wrap: wrap; }
		.ih_wrap .ih_select option { color: var(--ih-text); background: var(--ih-bg-modal); }

		/* 现代页头，对齐系统级插件风格；UI4 嵌入软件中心 iframe 时隐藏重复页头与华硕骨架占位并归零左右偏移 */
		body.ih_embedded { margin: 0 !important; padding: 0 !important; overflow-x: hidden; }
		body.ih_embedded #TopBanner,
		body.ih_embedded #tabMenu,
		body.ih_embedded #footer { display: none !important; height: 0 !important; margin: 0 !important; padding: 0 !important; }
		body.ih_embedded table.content { width: 100% !important; margin: 0 auto !important; padding: 0 !important; }
		body.ih_embedded table.content > tbody > tr > td[width="17"],
		body.ih_embedded table.content > tbody > tr > td[width="202"],
		body.ih_embedded table.content > tbody > tr > td[width="10"] { display: none !important; }
		body.ih_embedded table.content table[width="98%"] { width: 100% !important; float: none !important; margin: 0 auto !important; }
		body.ih_embedded #FormTitle { width: 100% !important; height: auto !important; min-height: 0 !important; margin: 0 auto !important; }
		body.ih_embedded #FormTitle > tbody > tr > td { padding: 0 !important; }
		.ih_wrap.ih_embedded { padding: 12px 12px 12px; }
		.ih_wrap.ih_embedded .ih_header { display: none; }
		.ih_wrap.ih_embedded .ih_bar { margin-top: 0; }
		.ih_header {
			display: flex; align-items: center; justify-content: space-between;
			gap: 12px; padding-bottom: 10px;
			border-bottom: 1px solid var(--ih-border);
		}
		.ih_title_group { min-width: 0; }
		.ih_title {
			display: inline-flex; align-items: center; flex-wrap: wrap; gap: 6px;
			font-size: 16px; font-weight: 700; color: var(--ih-text-strong);
		}
		.ih_gh_ver,
		.ih_gh_ver:link,
		.ih_gh_ver:visited,
		.ih_gh_ver:hover,
		.ih_gh_ver:active {
			display: inline-flex; align-items: center; gap: 5px;
			padding: 2px 6px; border-radius: 6px;
			color: inherit !important; text-decoration: none !important;
			font-size: 13px; font-weight: 600; line-height: 1.2;
			transition: background-color 0.15s ease;
		}
		.ih_gh_ver:hover {
			background: rgba(125, 125, 125, 0.18);
		}
		.ih_gh_ver svg {
			width: 16px; height: 16px; flex-shrink: 0;
			fill: currentColor; opacity: 0.65;
			transition: opacity 0.15s ease;
		}
		.ih_gh_ver:hover svg {
			opacity: 1;
		}
		.ih_desc {
			margin-top: 4px; font-size: 12px; color: var(--ih-text-muted); line-height: 1.5;
		}
		.ih_desc code {
			padding: 1px 5px; border-radius: 4px; font-size: 11px;
			background: var(--ih-btn-bg); color: var(--ih-text);
		}

		.ih_btn {
			display: inline-flex; align-items: center; justify-content: center;
			height: 28px !important; padding: 0 12px !important; font-size: 12px !important;
			line-height: 1 !important; border-radius: var(--ih-radius-sm) !important;
			border: 1px solid var(--ih-border) !important;
			background: var(--ih-btn-bg) !important; color: var(--ih-text) !important;
			cursor: pointer !important; white-space: nowrap; box-sizing: border-box !important;
			transition: background 0.15s, border-color 0.15s;
		}
		.ih_btn:hover { background: var(--ih-accent-soft) !important; border-color: var(--ih-accent-border) !important; color: var(--ih-link) !important; }
		.ih_btn_primary {
			background: var(--ih-primary) !important; border-color: var(--ih-primary-border) !important;
			color: #fff !important; font-weight: 600;
		}
		.ih_btn_primary:hover { background: var(--ih-primary-hover) !important; color: #fff !important; }
		.ih_btn_mini {
			display: inline-flex; align-items: center; justify-content: center;
			padding: 3px 9px; font-size: 11px; line-height: 1.3; cursor: pointer;
			background: var(--ih-btn-bg); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); border-radius: var(--ih-radius-sm);
			white-space: nowrap; transition: all 0.15s;
		}
		.ih_btn_danger { border-color: rgba(239,68,68,0.45); color: #ff9898; }
		.ih_wrap.ih_light .ih_btn_danger { color: #dc2626; }

		.ih_bar {
			display: flex; align-items: center; flex-wrap: wrap; gap: 8px;
			padding: 9px 12px; background: var(--ih-bg-card); border: 1px solid var(--ih-border);
			border-radius: var(--ih-radius); color: var(--ih-text); font-size: 12px; margin-top: 10px;
			width: 100%; box-sizing: border-box;
		}
		.ih_select, .ih_input {
			min-width: 0; max-width: 100%;
			height: 28px; box-sizing: border-box; padding: 0 8px;
			background: var(--ih-bg-input); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); border-radius: var(--ih-radius-sm);
			font-size: 12px; outline: none;
		}
		.ih_input:disabled { opacity: 0.48; cursor: not-allowed; }

		.ih_status_ok { color: var(--ih-ok); font-weight: 600; }
		.ih_status_warn { color: #ffd38a; font-weight: 600; }
		.ih_status_err { color: #ff9292; font-weight: 600; }

		/* 现代折叠设置卡片（替代旧式 FormTable） */
		.ih_settings_card {
			margin-top: 8px; background: var(--ih-bg-card); border: 1px solid var(--ih-border);
			border-radius: var(--ih-radius); overflow: hidden; font-size: 12px;
		}
		.ih_settings_head {
			padding: 8px 12px; background: var(--ih-bg-head);
			border-bottom: 1px solid var(--ih-border);
			font-weight: 600; color: var(--ih-text-strong);
			display: flex; justify-content: space-between; align-items: center;
		}
		.ih_settings_body {
			padding: 10px 12px; display: grid;
			grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 10px 14px;
		}
		.ih_field { min-width: 0; display: flex; flex-direction: column; gap: 4px; }
		.ih_field_full { grid-column: 1 / -1; }
		.ih_field label { font-size: 11px; color: var(--ih-text-muted); font-weight: 600; }
		.ih_field_row { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }

		/* 主工作区（自适应视口高度） */
		.ih_workspace {
			display: flex; gap: 12px; margin-top: 10px; align-items: stretch;
			width: 100%; box-sizing: border-box; overflow: hidden;
		}
		.ih_panel_left {
			width: 282px; flex: 0 0 282px; max-width: 282px; box-sizing: border-box;
			background: var(--ih-bg-card); border: 1px solid var(--ih-border); border-radius: var(--ih-radius);
			display: flex; flex-direction: column;
			height: calc(100vh - 180px); min-height: 320px; overflow: hidden;
		}
		.ih_panel_right {
			flex: 1 1 0; width: 0; min-width: 0; box-sizing: border-box;
			background: var(--ih-bg-card); border: 1px solid var(--ih-border); border-radius: var(--ih-radius);
			display: flex; flex-direction: column;
			height: calc(100vh - 180px); min-height: 320px; overflow: hidden;
		}
		.ih_panel_head {
			padding: 10px 12px; border-bottom: 1px solid var(--ih-border);
			background: var(--ih-bg-head); color: var(--ih-text); font-size: 12px;
		}
		.ih_panel_title {
			display: flex; justify-content: space-between; align-items: center;
			font-weight: 600; margin-bottom: 8px; gap: 6px; color: var(--ih-text-strong);
		}
		.ih_search_wrap {
			position: relative; display: flex; align-items: center; gap: 6px;
		}
		.ih_search {
			width: 100%; box-sizing: border-box; padding: 6px 26px 6px 10px;
			background: var(--ih-bg-input); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); border-radius: var(--ih-radius-sm);
			font-size: 12px; outline: none; transition: border-color 0.15s;
		}
		.ih_search_clear {
			position: absolute; right: 7px; top: 50%; transform: translateY(-50%);
			width: 16px; height: 16px; line-height: 15px; text-align: center;
			border-radius: 50%; background: var(--ih-border-strong); color: var(--ih-text-strong);
			font-size: 11px; cursor: pointer; display: none;
		}
		.ih_search_clear:hover { opacity: 0.85; }

		/* 左侧四态筛选标签 */
		.ih_client_filters {
			display: flex; gap: 4px; margin-top: 7px; flex-wrap: nowrap;
		}
		.ih_cfilter {
			flex: 1; text-align: center; padding: 3px 4px; font-size: 11px;
			border-radius: var(--ih-radius-sm); cursor: pointer; user-select: none;
			background: var(--ih-bg-input); color: var(--ih-text-muted);
			border: 1px solid var(--ih-border); transition: all 0.15s;
			white-space: nowrap;
		}
		#app .ih_wrap .ih_cat_tab.active,
		#app .ih_wrap .ih_subcat_tab.active,
		#app .ih_wrap .ih_cfilter.active {
			background: var(--ih-primary); border-color: var(--ih-primary-border);
			color: #fff; font-weight: 600;
		}

		.ih_client_list { flex: 1; overflow-y: auto; padding: 8px; }
		.ih_client_item {
			display: flex; align-items: center; gap: 9px; padding: 7px 8px;
			border-radius: var(--ih-radius-sm); cursor: pointer; border: 1px solid transparent;
			border-left: 3px solid transparent; margin-bottom: 4px;
			transition: background 0.15s, border-color 0.15s;
		}
		.ih_client_item:hover { background: var(--ih-accent-soft); }
		#app .ih_wrap .ih_client_item.active {
			background: linear-gradient(90deg, var(--ih-accent-soft), transparent);
			border-color: var(--ih-accent-border); border-left-color: var(--ih-accent);
		}
		.ih_client_thumb {
			width: 40px; height: 40px; border-radius: 50%; flex-shrink: 0;
			background: var(--ih-bg-input); border: 1px solid var(--ih-border-strong);
			display: flex; align-items: center; justify-content: center;
			overflow: hidden; color: var(--ih-text-muted); font-size: 11px;
		}
		.ih_client_thumb.has-img { background: #f3f3f5; border-color: var(--ih-border-strong); }
		.ih_client_thumb img { width: 100%; height: 100%; object-fit: cover; display: block; }
		.ih_client_meta { flex: 1; min-width: 0; }
		.ih_client_name {
			color: var(--ih-text-strong); font-size: 12px; font-weight: 600;
			white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
		}
		.ih_client_sub {
			color: var(--ih-text-muted); font-size: 11px; margin-top: 2px;
			white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
		}
		.ih_dot {
			display: inline-block; width: 7px; height: 7px; border-radius: 50%;
			margin-right: 4px; vertical-align: middle;
		}
		.ih_dot_on { background: var(--ih-ok); }
		.ih_dot_off { background: #64748b; }
		.ih_static_tag {
			display: inline-block; font-size: 10px; line-height: 1.3; padding: 0 4px;
			border-radius: 4px; margin-left: 4px; vertical-align: baseline;
			background: var(--ih-accent-soft); color: var(--ih-link);
			border: 1px solid var(--ih-accent-border);
		}
		.ih_selected_bar {
			padding: 7px 10px; border-top: 1px solid var(--ih-border);
			background: var(--ih-bg-head); color: var(--ih-text-muted); font-size: 11px;
			display: flex; justify-content: space-between; align-items: center; gap: 6px;
		}

		/* 右侧吸顶目标设备防误触栏 */
		.ih_target_bar {
			display: flex; align-items: center; justify-content: space-between; gap: 8px; flex-wrap: wrap;
			padding: 6px 9px; margin-bottom: 8px; border-radius: var(--ih-radius-sm);
			background: var(--ih-bg-sub); border: 1px solid var(--ih-border);
		}
		.ih_target_left {
			display: flex; align-items: center; gap: 8px; min-width: 0; flex: 1 1 155px;
		}
		.ih_target_avatar {
			width: 28px; height: 28px; border-radius: 50%; flex-shrink: 0;
			background: var(--ih-bg-input); border: 1px solid var(--ih-border-strong);
			display: flex; align-items: center; justify-content: center;
			overflow: hidden; font-size: 10px; color: var(--ih-text-muted);
		}
		.ih_target_avatar.has-img { background: #f3f3f5; }
		.ih_target_avatar img { width: 100%; height: 100%; object-fit: cover; display: block; }
		.ih_target_text {
			min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
			font-size: 12px; color: var(--ih-text);
		}
		.ih_target_actions {
			display: flex; align-items: center; gap: 5px; flex-wrap: wrap; max-width: 100%;
		}

		/* 一级横向胶囊分类栏 */
		.ih_cats_wrap {
			display: flex; align-items: center; gap: 4px; margin-top: 8px;
			width: 100%; overflow: hidden; box-sizing: border-box;
		}
		.ih_scroll_btn {
			width: 22px; height: 24px; line-height: 22px; text-align: center;
			background: var(--ih-bg-input); color: var(--ih-text-muted);
			border: 1px solid var(--ih-border-strong); border-radius: var(--ih-radius-sm);
			cursor: pointer; flex-shrink: 0; font-size: 14px; user-select: none;
		}
		.ih_cats {
			width: 0; flex: 1 1 0; min-width: 0; display: flex; flex-wrap: nowrap; align-items: center;
			gap: 6px; overflow-x: auto; white-space: nowrap; scrollbar-width: none; padding: 2px 0;
		}
		.ih_cats::-webkit-scrollbar { display: none; }
		.ih_cat_tab {
			display: inline-flex; align-items: center; gap: 4px; flex-shrink: 0;
			padding: 4px 10px; font-size: 11px; border-radius: var(--ih-radius-pill); cursor: pointer;
			background: var(--ih-bg-input); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); user-select: none; transition: all 0.15s;
		}
		.ih_cat_tab .ih_cnt {
			font-size: 10px; opacity: 0.82; background: rgba(0,0,0,0.22);
			padding: 0 5px; border-radius: var(--ih-radius-pill);
		}
		.ih_wrap.ih_light .ih_cat_tab:not(.active) .ih_cnt { background: rgba(15,23,42,0.08); }

		/* 二级厂商筛选独立底板 */
		.ih_subcats_panel {
			margin-top: 8px; padding: 7px 8px; background: var(--ih-bg-sub);
			border: 1px solid var(--ih-border-strong); border-radius: var(--ih-radius-sm);
		}
		.ih_subcats_head {
			display: flex; justify-content: space-between; align-items: center;
			margin-bottom: 6px; font-size: 11px; color: var(--ih-text-muted);
		}
		.ih_subcats {
			display: flex; flex-wrap: wrap; gap: 5px;
			max-height: 58px; overflow: hidden; transition: max-height 0.2s;
		}
		.ih_subcats.expanded { max-height: 170px; overflow-y: auto; }
		.ih_subcat_tab {
			display: inline-flex; align-items: center; gap: 3px;
			padding: 3px 8px; font-size: 11px; line-height: 18px; border-radius: var(--ih-radius-sm); cursor: pointer;
			background: var(--ih-bg-chip); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); user-select: none; transition: all 0.15s;
		}

		/* 智能匹配推荐条 */
		.ih_rec_bar {
			margin-top: 8px; padding: 6px 8px; border-radius: var(--ih-radius-sm);
			background: var(--ih-bg-sub); border: 1px dashed var(--ih-accent-border);
			display: none; align-items: center; gap: 6px; flex-wrap: wrap;
		}
		.ih_rec_label { font-size: 11px; color: var(--ih-link); font-weight: 600; white-space: nowrap; }
		.ih_rec_chip {
			display: inline-flex; align-items: center; gap: 5px;
			padding: 2px 7px 2px 3px; border-radius: var(--ih-radius-pill); cursor: pointer;
			background: var(--ih-bg-chip); border: 1px solid var(--ih-border-strong);
			color: var(--ih-text); font-size: 11px; max-width: 148px;
			transition: border-color 0.15s, transform 0.1s;
		}
		.ih_rec_chip:hover { border-color: var(--ih-accent-border); transform: translateY(-1px); }
		.ih_rec_chip img {
			width: 20px; height: 20px; border-radius: 50%; background: #f3f3f5;
			object-fit: contain; flex-shrink: 0;
		}
		.ih_rec_chip span { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }

		.ih_more_wrap { grid-column: 1 / -1; text-align: center; padding: 10px 0 6px; }

		/* 图标网格与预览底座 */
		.ih_icon_grid {
			flex: 1; overflow-y: auto; padding: 10px;
			display: grid; grid-template-columns: repeat(auto-fill, minmax(110px, 1fr));
			gap: 10px; align-content: start;
		}
		.ih_icon_card {
			background: var(--ih-bg-chip); border: 1px solid var(--ih-border); border-radius: var(--ih-radius);
			padding: 9px 6px 7px; text-align: center; cursor: pointer;
			transition: border-color 0.15s, transform 0.12s, background 0.15s, box-shadow 0.15s;
		}
		.ih_icon_card:hover {
			border-color: var(--ih-accent-border); background: var(--ih-accent-soft); transform: translateY(-2px);
			box-shadow: 0 4px 12px rgba(0,0,0,0.22);
		}
		.ih_icon_frame {
			width: 68px; height: 68px; margin: 0 auto 6px; border-radius: 14px;
			background: #f3f3f5; overflow: hidden; border: 1px solid rgba(148,163,184,0.25);
			display: flex; align-items: center; justify-content: center;
			transition: border-radius 0.2s;
		}
		.ih_icon_grid.round-preview .ih_icon_frame { border-radius: 50%; }
		.ih_icon_frame img { width: 100%; height: 100%; object-fit: contain; display: block; }
		.ih_icon_name {
			color: var(--ih-text); font-size: 11px; line-height: 1.3;
			height: 28px; overflow: hidden; word-break: break-all;
			display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;
		}
		.ih_empty {
			grid-column: 1 / -1; text-align: center; color: var(--ih-text-muted);
			padding: 36px 16px; font-size: 12px; line-height: 1.7;
		}

		/* 悬浮 Toast（不占文档流，消除页面跳动） */
		.ih_toast {
			position: fixed; right: 22px; bottom: 22px; z-index: 9999;
			max-width: 390px; padding: 10px 14px; border-radius: var(--ih-radius); font-size: 12px;
			line-height: 1.45; background: var(--ih-bg-modal); border: 1px solid var(--ih-accent);
			color: var(--ih-text-strong); box-shadow: 0 10px 28px rgba(0,0,0,0.45);
			display: none; cursor: pointer;
		}

		/* 本地图片直传裁切与设备编辑弹窗 */
		.ih_modal_mask {
			position: fixed; left: 0; top: 0; right: 0; bottom: 0;
			background: rgba(0,0,0,0.65); z-index: 9998;
			display: none; align-items: center; justify-content: center; padding: 16px;
		}
		.ih_modal {
			width: 100%; max-width: 380px; border-radius: var(--ih-radius);
			background: var(--ih-bg-modal); border: 1px solid var(--ih-border-strong, #334155);
			color: var(--ih-text, #e6edf5); box-shadow: 0 18px 40px rgba(0,0,0,0.5); overflow: hidden;
		}
		.ih_modal_head {
			padding: 10px 14px; background: var(--ih-bg-head, #1d2530);
			border-bottom: 1px solid var(--ih-border, rgba(255,255,255,0.09));
			display: flex; justify-content: space-between; align-items: center;
			font-weight: 600; font-size: 13px; color: var(--ih-text-strong, #f8fafc);
		}
		.ih_modal_body { padding: 14px; font-size: 12px; }
		.ih_upload_preview_box {
			width: 128px; height: 128px; margin: 0 auto 12px;
			border-radius: 22px; overflow: hidden;
			border: 1px solid var(--ih-border-strong, #334155);
			background: repeating-conic-gradient(#cbd5e1 0% 25%, #e2e8f0 0% 50%) 50% / 16px 16px;
		}
		.ih_upload_preview_box.round { border-radius: 50%; }
		.ih_upload_preview_box canvas { width: 128px; height: 128px; display: block; }
		.ih_modal_opt { margin-bottom: 10px; display: flex; align-items: center; gap: 8px; }
		.ih_edit_meta {
			padding: 2px 10px; margin-bottom: 12px; border-radius: var(--ih-radius-sm); font-size: 11px;
			background: var(--ih-bg-sub, #131922); border: 1px solid var(--ih-border, rgba(255,255,255,0.09));
			color: var(--ih-text-muted, #94a3b8);
		}
		.ih_meta_row {
			display: flex; align-items: center; justify-content: space-between; gap: 10px;
			padding: 6px 0; border-bottom: 1px solid var(--ih-border, rgba(255,255,255,0.09));
		}
		.ih_meta_row:last-child { border-bottom: none; }
		.ih_meta_k { color: var(--ih-text-muted, #94a3b8); white-space: nowrap; }
		.ih_meta_v {
			display: inline-flex; align-items: center; gap: 6px;
			color: var(--ih-text-strong, #f8fafc); font-weight: 600;
			font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
		}
		.ih_meta_badge {
			font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
			font-size: 10px; font-weight: 600; padding: 1px 6px; border-radius: var(--ih-radius-pill);
			line-height: 1.4; white-space: nowrap;
		}
		.ih_meta_badge_ok { background: rgba(16,185,129,0.16); color: #34d399; border: 1px solid rgba(16,185,129,0.35); }
		.ih_meta_badge_warn { background: rgba(245,158,11,0.16); color: #fbbf24; border: 1px solid rgba(245,158,11,0.35); }
		.ih_meta_badge_dyn { background: rgba(148,163,184,0.14); color: var(--ih-text-muted, #94a3b8); border: 1px solid var(--ih-border-strong, #334155); }
		.ih_wrap.ih_light .ih_meta_badge_ok { color: #056446; background: rgba(16,185,129,0.12); }
		.ih_wrap.ih_light .ih_meta_badge_warn { color: #92400e; background: rgba(245,158,11,0.12); }
		.ih_edit_group { margin-bottom: 12px; }
		.ih_edit_label_row {
			display: flex; justify-content: space-between; align-items: center;
			margin-bottom: 5px; font-size: 11px; font-weight: 600; color: var(--ih-text-muted, #94a3b8);
		}
		.ih_edit_hint {
			margin-top: 5px; font-size: 11px; color: var(--ih-text-muted, #94a3b8); line-height: 1.45;
		}
		.ih_edit_err {
			margin-top: 8px; padding: 6px 9px; border-radius: var(--ih-radius-sm); font-size: 11px;
			background: rgba(239,68,68,0.14); border: 1px solid rgba(239,68,68,0.45);
			color: #fca5a5; display: none;
		}
		.ih_wrap.ih_light .ih_edit_err { color: #b91c1c; background: rgba(239,68,68,0.08); }
		.ih_apply_preview_row {
			display: flex; align-items: center; gap: 12px; margin-bottom: 12px;
			padding: 9px 10px; border-radius: var(--ih-radius-sm); background: var(--ih-bg-sub, #0f172a);
			border: 1px solid var(--ih-border, rgba(255,255,255,0.09));
		}
		.ih_apply_preview_box {
			width: 60px; height: 60px; flex-shrink: 0; border-radius: 12px;
			background: #f3f3f5; display: flex; align-items: center; justify-content: center;
			overflow: hidden; border: 1px solid rgba(15,23,42,0.12);
		}
		.ih_apply_preview_box.round { border-radius: 50%; }
		.ih_apply_preview_box img { width: 52px; height: 52px; object-fit: contain; }
		.ih_apply_target_info { flex: 1; min-width: 0; font-size: 12px; line-height: 1.5; }
		.ih_apply_target_info .ih_apply_sub {
			font-size: 11px; color: var(--ih-text-muted, #94a3b8);
			overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
		}
		.ih_modal_foot {
			padding: 10px 14px; border-top: 1px solid var(--ih-border, rgba(255,255,255,0.09));
			display: flex; justify-content: flex-end; gap: 8px;
		}

		/* 用背景绘制四角，不占用面板的内容区域。 */
		.ih_bar, .ih_settings_card, .ih_panel_left, .ih_panel_right {
			box-shadow: var(--ih-shadow);
			--ih-mark: linear-gradient(var(--ih-corner),var(--ih-corner));
		}
		#app[skin=ROG].ih_dark .ih_bar { --ih-corner: var(--ih-accent); }
		#app.ih_dark .ih_bar { border-color: var(--ih-accent-border); }
		#app[skin=TS].ih_dark .ih_bar, #app[skin=TX].ih_dark .ih_bar {
			box-shadow: inset 0 2px var(--ih-accent), var(--ih-shadow);
		}
		#app[skin=ROG].ih_dark .ih_wrap :is(.ih_bar,.ih_settings_card,.ih_panel_left,.ih_panel_right),
		#app[skin=TUF].ih_dark .ih_wrap :is(.ih_bar,.ih_settings_card,.ih_panel_left,.ih_panel_right) {
			background-image: var(--ih-mark),var(--ih-mark),var(--ih-mark),var(--ih-mark),
				var(--ih-mark),var(--ih-mark),var(--ih-mark),var(--ih-mark);
			background-position: left top,left top,right top,right top,
				left bottom,left bottom,right bottom,right bottom;
			background-size: 1px 6px,6px 1px;
			background-repeat: no-repeat;
			background-origin: border-box;
		}
		.ih_wrap :is(.ih_select,.ih_input,.ih_search) { color: var(--ih-text-strong); }
		.ih_wrap input::placeholder { color: var(--ih-text-muted); opacity: .80; }
		.ih_wrap input[type=checkbox], .ih_wrap input[type=range] { accent-color: var(--ih-accent); }
		.ih_wrap :is(.ih_btn_mini,.ih_scroll_btn,.ih_cat_tab,.ih_subcat_tab,.ih_cfilter):hover {
			color: var(--ih-link);
			background: var(--ih-accent-soft);
			border-color: var(--ih-accent-border);
		}
		.ih_wrap :is(.ih_input,.ih_search,.ih_select):focus {
			border-color: var(--ih-accent);
			box-shadow: 0 0 0 2px var(--ih-accent-soft);
		}
		.ih_wrap .ih_btn_danger:hover { border-color: #ef4444; background: rgba(220,38,38,.18); color: #ffb7b7; }
		.ih_wrap.ih_light .ih_btn_danger:hover { color: #991b1b; }

		/* 保留原生滚动和拖动，单独处理双栏、展开的分类和弹窗。 */
		.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal)::-webkit-scrollbar {
			width: 6px; height: 6px;
		}
		.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal)::-webkit-scrollbar-track,
		.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal)::-webkit-scrollbar-corner {
			background: transparent;
		}
		.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal)::-webkit-scrollbar-thumb {
			background: var(--ih-thumb); border-radius: 999px;
		}
		.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal)::-webkit-scrollbar-thumb:hover {
			background: var(--ih-accent);
		}
		@supports not selector(::-webkit-scrollbar) {
			.ih_wrap :is(.ih_client_list,.ih_icon_grid,.ih_subcats,.ih_modal) {
				scrollbar-width: thin; scrollbar-color: var(--ih-thumb) transparent;
			}
		}

		@media (max-width: 760px) {
			.ih_workspace { flex-direction: column; }
			.ih_panel_left { width: 100%; max-width: none; flex: none; min-height: 0; height: 340px !important; }
			.ih_panel_right { width: 100%; flex: none; min-height: 0; height: 560px !important; }
			.ih_toast { left: 14px; right: 14px; bottom: 14px; max-width: none; }
		}
	</style>
	<script>
		var API_BASE = (window.rootPath && window.rootPath !== "/") ? window.rootPath.replace(/\/$/, "") : "";
		var INDEX_CACHE_PREFIX = "ih_idx_cache_v1_";
		var INDEX_CACHE_TTL_MS = 30 * 60 * 1000;

		var db_ih = {};
		var lanInfo = { ip: "", mask: "255.255.255.0", dhcpStaticX: "0", swMode: "1" };
		var clientsList = [];
		var clientsLoadSeq = 0;
		var editOrigNameInput = "";
		var editTargetMac = "";
		var selectedMac = "";
		var clientFilterMode = "all";
		var iconIndex = null;
		var activeGroup = "ALL";
		var activeCat = "ALL";
		var groupCatMap = Object.create(null);
		var filteredIcons = [];
		var renderedCount = 0;
		var ICON_PAGE_SIZE = 80;
		var subcatsExpanded = false;
		var previewRound = false;
		var activeMirrorKey = "";
		var customMirrorVal = "";
		var thumbFailCount = 0;
		var autoHealDone = false;
		var indexLoadSeq = 0;
		var applyBusy = false;
		var searchTimer = null;
		var toastTimer = null;
		var uploadImageEl = null;
		var uploadFileName = "";
		var uploadTargetMac = "";
		var pendingApplyIcon = null;

		var MIRROR_LABELS = {
			auto: "自动选择",
			fastly: "jsDelivr (Fastly)",
			gcore: "jsDelivr (Gcore)",
			cdn: "jsDelivr (默认)",
			ghfast: "ghfast.top 反代",
			ghproxy: "gh-proxy.com 反代",
			raw: "GitHub Raw 直连",
			custom: "自定义加速前缀",
			router: "路由器中转拉取"
		};

		var CLIENT_ALIAS_TOKENS = {
			iphone: ["iphone", "苹果", "apple"],
			ipad: ["ipad", "苹果", "平板"],
			macbook: ["macbook", "mac", "笔记本", "苹果"],
			mbp: ["macbook", "mac", "笔记本"],
			mba: ["macbook", "mac", "笔记本"],
			imac: ["imac", "mac", "苹果"],
			macmini: ["mac", "mini", "苹果"],
			macstudio: ["mac", "studio", "苹果"],
			appletv: ["apple", "tv", "电视盒"],
			homepod: ["homepod", "音箱", "苹果"],
			applewatch: ["watch", "手表", "apple"],
			visionpro: ["vision", "pro", "apple"],
			roborock: ["roborock", "石头", "扫地", "扫拖"],
			rockrobo: ["roborock", "石头", "扫地", "扫拖"],
			narwal: ["narwal", "云鲸", "扫地", "扫拖", "洗地"],
			narwa: ["narwal", "云鲸", "扫地", "扫拖", "洗地"],
			"云鲸": ["云鲸", "narwal"],
			dreame: ["dreame", "追觅", "扫地", "扫拖"],
			aqara: ["aqara", "绿米", "网关", "开关"],
			lumi: ["aqara", "绿米", "xiaomi", "米家"],
			yeelight: ["yeelight", "易来", "灯"],
			yeelink: ["yeelight", "易来", "灯"],
			xiaomi: ["xiaomi", "米家", "小米"],
			mijia: ["米家", "小米"],
			zhimi: ["智米", "空气净化", "风扇"],
			smartmi: ["智米", "空气净化", "风扇"],
			chunmi: ["米家", "电饭煲", "电磁炉"],
			midjd: ["米家", "冰箱", "洗衣机"],
			mibx: ["米家", "洗衣机", "冰箱"],
			yunmi: ["云米", "viomi"],
			viomi: ["云米"],
			deerma: ["米家", "吸尘器", "加湿器"],
			philips: ["philips", "飞利浦", "灯"],
			cuco: ["gosund", "插座", "插排"],
			gosund: ["gosund", "插座", "插排"],
			chuangmi: ["小白摄像机", "摄像机", "网关"],
			imilab: ["小白摄像机", "摄像机"],
			nvcsmt: ["雷士照明", "灯"],
			opple: ["欧普照明", "灯"],
			aupu: ["奥普", "浴霸"],
			fengmi: ["峰米", "投影仪"],
			formovie: ["峰米", "投影仪"],
			dooya: ["杜亚", "窗帘"],
			loock: ["鹿客", "门锁"],
			petkit: ["小佩", "petkit"],
			xgimi: ["极米", "投影仪"],
			bull: ["公牛", "插座"],
			candysigh: ["制糖工厂"],
			"制糖工厂": ["制糖工厂", "candysigh"],
			benq: ["benq", "明基", "screenbar"],
			"明基": ["benq", "明基"],
			screenbar: ["screenbar", "benq", "明基"],
			lgwebostv: ["lg", "电视"],
			synology: ["synology", "群晖", "nas"],
			diskstation: ["synology", "群晖", "nas"],
			ugreen: ["ugreen", "绿联", "nas"],
			zspace: ["zspace", "极空间", "nas"],
			"极空间": ["zspace", "极空间", "nas"],
			qnap: ["qnap", "威联通", "nas"],
			tplink: ["tp-link", "普联", "交换机"],
			"tp-link": ["tp-link", "普联", "交换机"],
			seekwan: ["seekwan", "xikestor", "兮克", "交换机"],
			xikestor: ["seekwan", "xikestor", "兮克", "交换机"],
			mercury: ["mercury", "水星", "交换机"],
			easepi: ["easepi", "软路由"],
			ireader: ["ireader", "掌阅", "电纸书"],
			micar: ["小米汽车", "su7", "yu7"],
			su7: ["su7", "小米汽车"],
			yu7: ["yu7", "小米汽车"],
			"8h": ["8h", "电动床", "床垫"],
			ecoflow: ["ecoflow", "正浩"],
			caldigit: ["caldigit"],
			playstation: ["ps5", "ps4", "playstation"],
			ps5: ["ps5", "playstation"],
			portal: ["portal", "playstation"],
			nintendo: ["switch", "任天堂"],
			huawei: ["huawei", "华为", "荣耀"],
			honor: ["honor", "荣耀", "华为"],
			matepad: ["matepad", "华为"],
			matebook: ["matebook", "华为"],
			oppo: ["oppo", "reno", "find"],
			vivo: ["vivo", "iqoo"],
			iqoo: ["iqoo", "vivo"],
			oneplus: ["一加", "oneplus", "oppo"],
			samsung: ["samsung", "galaxy", "三星"],
			galaxy: ["galaxy", "samsung", "三星"],
			pixel: ["pixel", "google"],
			nest: ["nest", "google", "智能家居"],
			surface: ["surface", "microsoft", "微软"],
			xbox: ["xbox", "微软"],
			redmi: ["redmi", "小米", "米家"],
			lenovo: ["lenovo", "联想"],
			thinkpad: ["thinkpad", "联想"],
			thinkbook: ["thinkbook", "联想"],
			istoreos: ["istoreos"],
			homeassistant: ["homeassistant"],
			openclaw: ["openclaw"],
			"小氪": ["饮水机", "米家"],
			asus: ["asus", "华硕", "路由器"],
			rog: ["rog", "玩家国度", "华硕"]
		};

		var IOT_CAT_TOKENS = {
			gateway: ["网关"],
			light: ["灯"],
			bulb: ["灯泡", "灯"],
			ceiling: ["吸顶灯", "灯"],
			lamp: ["台灯", "灯"],
			airpurifier: ["净化器"],
			purifier: ["净化器", "净水器"],
			humidifier: ["加湿器"],
			vacuum: ["扫地", "扫拖"],
			sweeper: ["扫地", "扫拖"],
			fridge: ["冰箱"],
			washer: ["洗衣机"],
			dryer: ["烘干", "干衣"],
			aircondition: ["空调"],
			acpartner: ["空调伴侣", "空调"],
			camera: ["摄像机"],
			doorbell: ["门铃"],
			plug: ["插座", "插排"],
			curtain: ["窗帘"],
			lock: ["门锁"],
			fan: ["风扇", "循环扇"],
			projector: ["投影仪"],
			wifispeaker: ["音箱"],
			speaker: ["音箱"],
			cooker: ["电饭煲"],
			kettle: ["水壶"],
			waterpuri: ["净水器"],
			waterheater: ["热水器"],
			airer: ["晾衣机", "晾衣架"],
			dishwasher: ["洗碗机"],
			hood: ["油烟机", "净烟机"],
			derh: ["除湿机"],
			heater: ["取暖器", "暖风机", "电暖器"],
			feeder: ["喂食器"],
			pet_waterer: ["饮水机"],
			fishbowl: ["鱼缸"],
			oven: ["微蒸烤", "烤箱", "蒸烤箱"],
			fryer: ["空气炸锅"],
			coffee: ["咖啡机"],
			toilet: ["马桶"],
			mop: ["洗地机"],
			blanket: ["电热毯"],
			bhf: ["浴霸"],
			tv: ["电视"]
		};

		var GENERIC_BRAND_TOKENS = {
			xiaomi: true, "小米": true, "米家": true, apple: true, "苹果": true,
			huawei: true, "华为": true, "荣耀": true, samsung: true, "三星": true,
			oppo: true, vivo: true, google: true, microsoft: true, "微软": true,
			lenovo: true, "联想": true, nas: true
		};
		var EDITION_TIE_TOKENS = {
			pro: true, max: true, plus: true, ultra: true, mini: true, air: true, lite: true, se: true
		};

		var FALLBACK_SVG_URI = "data:image/svg+xml;charset=utf-8," + encodeURIComponent(
			"<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'>" +
			"<rect width='64' height='64' rx='12' fill='#e2e8f0'/>" +
			"<circle cx='32' cy='26' r='8' fill='#94a3b8'/>" +
			"<path d='M16 48c3-8 29-8 32 0' fill='#94a3b8'/></svg>"
		);

		function menu_hook(title, tab) {
			tabtitle[tabtitle.length - 1] = new Array("", "IconHub 图标补完计划");
			tablink[tablink.length - 1] = new Array("", "Module_iconhub.asp");
		}

		function E(id) { return document.getElementById(id); }

		function makeReqId() {
			return Date.now().toString(36) + Math.random().toString(36).slice(2, 6);
		}

		function escapeHtml(str) {
			return String(str || "")
				.replace(/&/g, "&amp;")
				.replace(/</g, "&lt;")
				.replace(/>/g, "&gt;")
				.replace(/"/g, "&quot;")
				.replace(/'/g, "&#39;");
		}

		function formatMac(mac12) {
			var s = String(mac12 || "").replace(/[^0-9A-Fa-f]/g, "").toUpperCase();
			if (s.length !== 12) return s;
			return s.match(/.{2}/g).join(":");
		}

		function b64ToUtf8(b64) {
			if (!b64) return "";
			try {
				var bin = atob(b64);
				var bytes = new Uint8Array(bin.length);
				for (var i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
				return new TextDecoder().decode(bytes);
			} catch (e) {
				return "";
			}
		}

		function utf8ToB64(str) {
			if (!str) return "";
			var bytes = new TextEncoder().encode(str);
			var bin = "";
			for (var i = 0; i < bytes.length; i++) bin += String.fromCharCode(bytes[i]);
			return btoa(bin);
		}

		function utf8ByteLen(str) {
			if (!str) return 0;
			return new TextEncoder().encode(str).length;
		}

		function getBgLuminance(el) {
			if (!el || !window.getComputedStyle) return null;
			var bg = window.getComputedStyle(el).backgroundColor || "";
			var m = bg.match(/rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([\d.]+))?\s*\)/i);
			if (!m) return null;
			if (m[4] !== undefined && parseFloat(m[4]) === 0) return null;
			return 0.299 * parseInt(m[1], 10) + 0.587 * parseInt(m[2], 10) + 0.114 * parseInt(m[3], 10);
		}

		function applyThemeContrast() {
			var els = [
				$("#FormTitle td")[0],
				document.getElementById("FormTitle"),
				document.body
			];
			var lum = null;
			for (var i = 0; i < els.length; i++) {
				lum = getBgLuminance(els[i]);
				if (lum !== null) break;
			}
			var isLight = (lum !== null && lum > 155);
			try { if (window.parent.webWrapper) isLight = true; } catch (e) {}
			$("#app").toggleClass("ih_dark", !isLight);
			$(".ih_wrap").toggleClass("ih_light", isLight);
		}

		function set_skin() {
			var skn = '<% nvram_get("sc_skin"); %>'.trim().toUpperCase();
			if (skn === "TX") skn = "TS";
			if (["ASUSWRT", "ROG", "TS", "TUF"].indexOf(skn) !== -1) {
				$("#app").attr("skin", skn);
			} else {
				$("#app").attr("skin", "ASUSWRT");
			}
			applyThemeContrast();
		}

		if (typeof window.reload_Soft_Center !== "function") {
			window.reload_Soft_Center = function() {
				location.href = "/Module_Softcenter.asp";
			};
		}

		function hideToast() {
			var el = E("ih_toast");
			if (el) el.style.display = "none";
		}

		function showToast(msg, level) {
			var el = E("ih_toast");
			if (!el) return;
			if (toastTimer) { clearTimeout(toastTimer); toastTimer = null; }
			el.style.display = "block";
			el.style.borderColor = (level === "err") ? "#ef4444" : ((level === "ok") ? "#10b981" : "var(--ih-accent)");
			el.innerHTML = escapeHtml(msg);
			var ttl = (level === "err") ? 6000 : 3800;
			toastTimer = setTimeout(function() { el.style.display = "none"; }, ttl);
		}

		function callApi(action, fields, timeoutMs, onSuccess, onError) {
			var id = parseInt(Math.random() * 100000000, 10);
			var params = Array.isArray(action) ? action : [action];
			var postData = { "id": id, "method": "iconhub_api.sh", "params": params, "fields": fields || {} };
			$.ajax({
				type: "POST",
				url: API_BASE + "/_api/",
				cache: false,
				timeout: timeoutMs || 8000,
				data: JSON.stringify(postData),
				dataType: "json",
				success: function(res) {
					if (typeof onSuccess === "function") onSuccess(res ? res.result : "");
				},
				error: function(xhr, status) {
					if (typeof onError === "function") onError(status || "network error");
				}
			});
		}

		function fetchTempText(filename, timeoutMs, onSuccess, onError) {
			$.ajax({
				type: "GET",
				url: API_BASE + "/_temp/" + filename + "?_=" + Date.now(),
				cache: false,
				timeout: timeoutMs || 8000,
				dataType: "text",
				success: function(txt) {
					if (typeof onSuccess === "function") onSuccess(txt || "");
				},
				error: function(xhr, status) {
					if (typeof onError === "function") onError(status || "temp read error");
				}
			});
		}

		function getTopSameOriginWin() {
			var cur = window;
			try {
				while (cur.frameElement && cur.parent && cur.parent !== cur) {
					void cur.parent.location.href;
					cur = cur.parent;
				}
			} catch (e) {}
			return cur;
		}

		// 兼容 UI4 多层嵌套 iframe 与 UI3 独立页面，双向钳制并自校准消除滚动条
		function syncWorkspaceHeight() {
			var ws = E("ih_workspace");
			var left = E("ih_panel_left");
			var right = E("ih_panel_right");
			if (!ws || !left || !right) return;
			var inFrame = false;
			try { inFrame = !!(window.frameElement && window.parent && window.parent !== window); } catch (e) {}
			if (document.body) $(document.body).toggleClass("ih_embedded", inFrame);
			$(".ih_wrap").toggleClass("ih_embedded", inFrame);
			if ((window.innerWidth || document.documentElement.clientWidth || 960) <= 760) {
				left.style.height = "";
				right.style.height = "";
				return;
			}
			var scrollY = window.pageYOffset || document.documentElement.scrollTop || 0;
			var wsDocTop = Math.max(0, ws.getBoundingClientRect().top + scrollY);

			var frameOffsetTop = 0;
			var topWin = window;
			try {
				var cur = window;
				while (cur.frameElement && cur.parent && cur.parent !== cur) {
					var fe = cur.frameElement;
					var pWin = cur.parent;
					void pWin.location.href;
					var fr = fe.getBoundingClientRect();
					var pScroll = pWin.pageYOffset || (pWin.document && pWin.document.documentElement && pWin.document.documentElement.scrollTop) || 0;
					var el = fe.parentElement;
					while (el && pWin.document && el !== pWin.document.body && el !== pWin.document.documentElement) {
						if (el.scrollTop) pScroll += el.scrollTop;
						el = el.parentElement;
					}
					frameOffsetTop += Math.max(0, fr.top + pScroll);
					cur = pWin;
					topWin = pWin;
				}
			} catch (e) {}

			var selfVh = window.innerHeight || document.documentElement.clientHeight || 800;
			var availH = selfVh;
			if (inFrame && topWin !== window) {
				var topVh = topWin.innerHeight || (topWin.document && topWin.document.documentElement && topWin.document.documentElement.clientHeight) || 0;
				if (topVh > 240 && frameOffsetTop < topVh - 240) {
					var topAvail = topVh - frameOffsetTop;
					availH = (selfVh >= 320) ? Math.min(selfVh, topAvail) : topAvail;
				}
			}
			var footer = E("footer");
			var bottomGap = inFrame ? 12 : (((footer && footer.offsetHeight > 0) ? footer.offsetHeight : 0) + 20);
			var h = Math.max(320, Math.floor(availH - wsDocTop - bottomGap));
			left.style.height = h + "px";
			right.style.height = h + "px";

			if (inFrame && selfVh >= 320) {
				var docH = Math.max(
					document.documentElement ? (document.documentElement.scrollHeight || 0) : 0,
					document.body ? (document.body.scrollHeight || 0) : 0
				);
				if (docH > selfVh) {
					var adj = Math.max(320, h - (docH - selfVh) - 2);
					left.style.height = adj + "px";
					right.style.height = adj + "px";
				}
			}
			if (typeof updateSubcatsToggle === "function") updateSubcatsToggle();
		}

		function init() {
			show_menu(menu_hook);
			set_skin();
			syncWorkspaceHeight();
			setTimeout(syncWorkspaceHeight, 80);
			setTimeout(syncWorkspaceHeight, 300);
			if (window.addEventListener) {
				window.addEventListener("resize", syncWorkspaceHeight);
				document.addEventListener("keydown", function(ev) {
					if (ev && ev.key === "Escape" && !applyBusy) {
						var am = E("ih_apply_modal"), em = E("ih_edit_modal"), um = E("ih_upload_modal");
						if (am && am.style.display === "flex") closeApplyIconModal();
						else if (em && em.style.display === "flex") closeEditClientModal();
						else if (um && um.style.display === "flex") closeUploadModal();
					}
				});
				try {
					var topWin = getTopSameOriginWin();
					if (topWin && topWin !== window && topWin.addEventListener) {
						topWin.addEventListener("resize", syncWorkspaceHeight);
						window.addEventListener("unload", function() {
							try { topWin.removeEventListener("resize", syncWorkspaceHeight); } catch (e) {}
						});
					}
				} catch (e) {}
			}
			loadLanInfo();
			loadConfig(function() {
				refreshClients();
				loadIconIndex(false);
			});
		}

		function loadLanInfo() {
			callApi("get_lan_info", {}, 6000, function(res) {
				if (!res || typeof res !== "string" || res.indexOf("|") === -1) return;
				var parts = res.trim().split("|");
				lanInfo.ip = (parts[0] && parts[0] !== "-") ? parts[0] : "";
				lanInfo.mask = parts[1] || "255.255.255.0";
				lanInfo.dhcpStaticX = parts[2] || "0";
				lanInfo.swMode = parts[3] || "1";
			});
		}

		function loadConfig(onDone) {
			$.ajax({
				type: "GET",
				url: API_BASE + "/_api/iconhub",
				async: true,
				timeout: 6000,
				success: function(data) {
					db_ih = (data && data.result && data.result[0]) ? data.result[0] : {};
					E("ih_repo").value = db_ih.iconhub_repo || "Rabbit-Spec/ASUS_Router_Icon";
					E("ih_branch").value = db_ih.iconhub_branch || "main";
					E("ih_mirror").value = db_ih.iconhub_mirror || "auto";
					E("ih_custom_mirror").value = db_ih.iconhub_custom_mirror || "";
					E("ih_icon_size").value = db_ih.iconhub_icon_size || "128";
					if (db_ih.iconhub_version) {
						E("ih_ver_badge").innerText = "v" + db_ih.iconhub_version;
					}
					customMirrorVal = E("ih_custom_mirror").value.trim();
					if (E("ih_mirror").value === "custom") {
						E("ih_settings_box").style.display = "block";
					}
				},
				complete: function() {
					syncWorkspaceHeight();
					if (typeof onDone === "function") onDone();
				}
			});
		}

		function toggleSettings() {
			var box = E("ih_settings_box");
			box.style.display = (box.style.display === "none") ? "block" : "none";
			syncWorkspaceHeight();
		}

		function onMirrorSelectChange() {
			var mirror = E("ih_mirror").value || "auto";
			var custom = E("ih_custom_mirror").value.trim();
			if (mirror === "custom") {
				E("ih_settings_box").style.display = "block";
				syncWorkspaceHeight();
				if (!custom) {
					try { E("ih_custom_mirror").focus(); } catch (e) {}
					showToast("请先填写自定义加速前缀，再点击「保存并刷新」。", "info");
					return;
				}
			}
			saveConfigAndReload();
		}

		function saveConfigAndReload() {
			var fields = {
				"iconhub_repo": E("ih_repo").value.trim() || "Rabbit-Spec/ASUS_Router_Icon",
				"iconhub_branch": E("ih_branch").value.trim() || "main",
				"iconhub_mirror": E("ih_mirror").value || "auto",
				"iconhub_custom_mirror": E("ih_custom_mirror").value.trim(),
				"iconhub_icon_size": E("ih_icon_size").value || "128"
			};
			customMirrorVal = fields.iconhub_custom_mirror;
			showToast("正在保存配置并刷新图标索引...", "info");
			callApi("save_config", fields, 6000, function(res) {
				if (res === "OK") {
					loadIconIndex(true);
				} else {
					showToast("保存配置失败: " + res, "err");
				}
			}, function(err) {
				showToast("保存配置请求失败: " + err, "err");
			});
		}

		function getRepoBranch() {
			return {
				repo: (E("ih_repo").value.trim() || "Rabbit-Spec/ASUS_Router_Icon"),
				branch: (E("ih_branch").value.trim() || "main")
			};
		}

		function buildAssetUrl(mirrorKey, relPath) {
			var rb = getRepoBranch();
			var cleanPath = String(relPath || "").replace(/^\/+/, "");
			var rawUrl = "https://raw.githubusercontent.com/" + rb.repo + "/" + rb.branch + "/" + cleanPath;
			var custom = (E("ih_custom_mirror").value || customMirrorVal || "").trim();

			if (mirrorKey === "fastly") return "https://fastly.jsdelivr.net/gh/" + rb.repo + "@" + rb.branch + "/" + cleanPath;
			if (mirrorKey === "gcore") return "https://gcore.jsdelivr.net/gh/" + rb.repo + "@" + rb.branch + "/" + cleanPath;
			if (mirrorKey === "cdn") return "https://cdn.jsdelivr.net/gh/" + rb.repo + "@" + rb.branch + "/" + cleanPath;
			if (mirrorKey === "ghfast") return "https://ghfast.top/" + rawUrl;
			if (mirrorKey === "ghproxy") return "https://gh-proxy.com/" + rawUrl;
			if (mirrorKey === "custom" && custom) {
				if (custom.indexOf("{url}") !== -1) {
					return custom.replace(/\{url\}/g, encodeURIComponent(rawUrl));
				}
				return custom.replace(/\/+$/, "") + "/" + rawUrl;
			}
			return rawUrl;
		}

		function getCandidateMirrors() {
			var mode = E("ih_mirror").value || "auto";
			var custom = E("ih_custom_mirror").value.trim();
			if (mode !== "auto") {
				if (mode === "custom" && !custom) return ["fastly", "gcore", "ghfast", "raw"];
				return [mode];
			}
			var list = [];
			if (custom) list.push("custom");
			list.push("fastly", "gcore", "ghfast", "cdn", "ghproxy", "raw");
			return list;
		}

		function getFreshOriginMirrors() {
			var custom = (E("ih_custom_mirror").value || customMirrorVal || "").trim();
			var list = [];
			if (custom) list.push("custom");
			list.push("ghfast", "ghproxy", "raw", "gcore", "cdn", "fastly");
			return list;
		}

		function getThumbFallbackMirrors() {
			var custom = (E("ih_custom_mirror").value || customMirrorVal || "").trim();
			var list = [];
			if (custom) list.push("custom");
			list.push("fastly", "gcore", "cdn", "ghfast", "ghproxy", "raw");
			return list;
		}

		function getIndexCacheKey() {
			var rb = getRepoBranch();
			var mode = E("ih_mirror").value || "auto";
			var custom = E("ih_custom_mirror").value.trim();
			return INDEX_CACHE_PREFIX + rb.repo + "@" + rb.branch + "|" + mode + "|" + custom;
		}

		function saveIndexCache(cacheKey, payload) {
			try {
				if (!window.sessionStorage) return;
				var staleKeys = [];
				for (var i = 0; i < window.sessionStorage.length; i++) {
					var k = window.sessionStorage.key(i);
					if (k && k.indexOf(INDEX_CACHE_PREFIX) === 0 && k !== cacheKey) {
						staleKeys.push(k);
					}
				}
				for (var j = 0; j < staleKeys.length; j++) {
					window.sessionStorage.removeItem(staleKeys[j]);
				}
				window.sessionStorage.setItem(cacheKey, JSON.stringify(payload));
			} catch (e) {}
		}

		function setSourceStatus(html) {
			var el = E("ih_source_status");
			if (!el) return;
			el.innerHTML = html;
		}

		function setConnectedStatus(sourceKey, data) {
			var label = MIRROR_LABELS[sourceKey] || sourceKey;
			var shortVer = (data && data.version) ? String(data.version).split(".")[0] : "";
			var count = (data && Array.isArray(data.icons)) ? data.icons.length : 0;
			var verHtml = shortVer ? (" · " + escapeHtml(shortVer)) : "";
			setSourceStatus(
				"<span class='ih_status_ok'>已连接 " + escapeHtml(label) +
				"</span> · <b>" + count + "</b> 个图标" + verHtml
			);
		}

		function loadIconIndex(forceRefresh, opts) {
			opts = opts || {};
			var isAutoHeal = !!opts.isAutoHeal;
			var preferFresh = !!opts.preferFreshOrigin;
			var seq = ++indexLoadSeq;
			var cacheKey = getIndexCacheKey();
			var prevMirror = activeMirrorKey;

			if (forceRefresh && !isAutoHeal) {
				autoHealDone = false;
			}
			if (forceRefresh) {
				try { window.sessionStorage && window.sessionStorage.removeItem(cacheKey); } catch (e) {}
			} else {
				try {
					if (window.sessionStorage) {
						var raw = window.sessionStorage.getItem(cacheKey);
						if (raw) {
							var parsed = JSON.parse(raw);
							if (parsed && parsed.ts && (Date.now() - parsed.ts < INDEX_CACHE_TTL_MS) &&
								parsed.data && Array.isArray(parsed.data.icons)) {
								autoHealDone = false;
								activeMirrorKey = parsed.mirrorKey || "fastly";
								onIndexLoaded(parsed.data, parsed.sourceKey || activeMirrorKey, true);
								return;
							}
						}
					}
				} catch (e) {}
			}

			var candidates = preferFresh ? getFreshOriginMirrors() : getCandidateMirrors();
			setSourceStatus("<span class='ih_status_warn'>" + (isAutoHeal ? "检测到缩略图失效，正在自动同步最新索引..." : "正在探测可用源...") + "</span>");
			if (!isAutoHeal) {
				E("ih_icon_grid").innerHTML = "<div class='ih_empty'>正在加载图标索引 (dist/icons.json)...</div>";
			}

			var idx = 0;
			function tryNext() {
				if (seq !== indexLoadSeq) return;
				if (idx >= candidates.length) {
					if (isAutoHeal) {
						setSourceStatus("<span class='ih_status_warn'>自动同步新索引失败，保留当前视图</span>");
						return;
					}
					setSourceStatus("<span class='ih_status_err'>直连源全部不可达</span>");
					E("ih_icon_grid").innerHTML =
						"<div class='ih_empty'>浏览器未能拉取到 <code>dist/icons.json</code>。<br/>" +
						"1. 若仓库尚未生成 <code>dist/icons.json</code>，请先在 GitHub Actions 运行构建。<br/>" +
						"2. 若国内网络拦截了公共节点，可点击下方按钮尝试路由器中转，或在「仓库设置」填写自定义加速前缀。<br/><br/>" +
						"<input type='button' class='ih_btn_mini' value='尝试路由器中转拉取索引' onclick='loadIndexViaRouter();' /></div>";
					return;
				}
				var mKey = candidates[idx++];
				var url = buildAssetUrl(mKey, "dist/icons.json");
				setSourceStatus("<span class='ih_status_warn'>" + (isAutoHeal ? "自动同步: " : "正在尝试: ") + escapeHtml(MIRROR_LABELS[mKey] || mKey) + "...</span>");
				$.ajax({
					type: "GET",
					url: url,
					jsonp: false,
					dataType: "json",
					cache: false,
					timeout: 5000,
					success: function(data) {
						if (seq !== indexLoadSeq) return;
						if (data && Array.isArray(data.icons)) {
							activeMirrorKey = mKey;
							saveIndexCache(cacheKey, {
								ts: Date.now(), mirrorKey: mKey, sourceKey: mKey, data: data
							});
							if (isAutoHeal && iconIndex &&
								String(data.version || "") === String(iconIndex.version || "") &&
								mKey === prevMirror) {
								setConnectedStatus(mKey, data);
								return;
							}
							onIndexLoaded(data, mKey, false, { preserveFilter: isAutoHeal });
						} else {
							tryNext();
						}
					},
					error: function() {
						if (seq !== indexLoadSeq) return;
						tryNext();
					}
				});
			}
			tryNext();
		}

		function loadIndexViaRouter() {
			var mode = E("ih_mirror").value || "auto";
			var routerMirror = (mode !== "auto" && mode !== "custom") ? mode : "ghfast";
			var tryUrl = buildAssetUrl(routerMirror, "dist/icons.json");
			var cacheKey = getIndexCacheKey();
			var reqId = makeReqId();
			var seq = ++indexLoadSeq;
			autoHealDone = false;
			setSourceStatus("<span class='ih_status_warn'>路由器正在拉取索引...</span>");
			callApi(["proxy_fetch", reqId], { "iconhub_proxy_url": tryUrl }, 18000, function(res) {
				if (seq !== indexLoadSeq) return;
				if (res !== "OK") {
					setSourceStatus("<span class='ih_status_err'>中转拉取失败: " + escapeHtml(res || "未知错误") + "</span>");
					return;
				}
				fetchTempText("iconhub_proxy_" + reqId + ".txt", 8000, function(b64) {
					if (seq !== indexLoadSeq) return;
					try {
						var txt = b64ToUtf8(b64.trim());
						var data = JSON.parse(txt);
						if (data && Array.isArray(data.icons)) {
							activeMirrorKey = routerMirror;
							saveIndexCache(cacheKey, {
								ts: Date.now(), mirrorKey: routerMirror, sourceKey: "router", data: data
							});
							onIndexLoaded(data, "router", false);
							return;
						}
					} catch (e) {}
					setSourceStatus("<span class='ih_status_err'>中转索引解析失败</span>");
				}, function(err) {
					if (seq !== indexLoadSeq) return;
					setSourceStatus("<span class='ih_status_err'>读取中转结果失败: " + escapeHtml(err) + "</span>");
				});
			}, function(err) {
				if (seq !== indexLoadSeq) return;
				setSourceStatus("<span class='ih_status_err'>中转请求失败: " + escapeHtml(err) + "</span>");
			});
		}

		function onIndexLoaded(data, sourceKey, fromCache, opts) {
			opts = opts || {};
			iconIndex = data;
			if (opts.preserveFilter) {
				var cats = data.categories || [];
				var grpExists = false;
				var catExists = false;
				for (var ci = 0; ci < cats.length; ci++) {
					var cObj = cats[ci];
					if (activeGroup !== "ALL" && cObj.group === activeGroup) grpExists = true;
					if (activeCat !== "ALL" && cObj.id === activeCat &&
						(activeGroup === "ALL" || cObj.group === activeGroup)) {
						catExists = true;
					}
				}
				if (activeGroup !== "ALL" && !grpExists) {
					activeGroup = "ALL";
					activeCat = "ALL";
				} else if (activeCat !== "ALL" && !catExists) {
					activeCat = "ALL";
				}
			} else {
				activeGroup = "ALL";
				activeCat = "ALL";
			}
			setConnectedStatus(sourceKey, data);
			renderCategories();
			renderRecommendations();
			renderIcons();
		}

		function renderCategories() {
			var box = E("ih_cats");
			var subPanel = E("ih_subcats_panel");
			var subBox = E("ih_subcats");
			if (!iconIndex) {
				box.innerHTML = "";
				subBox.innerHTML = "";
				subPanel.style.display = "none";
				return;
			}

			var cats = iconIndex.categories || [];
			groupCatMap = Object.create(null);
			var topItems = [];
			var seenGroup = Object.create(null);

			for (var i = 0; i < cats.length; i++) {
				var c = cats[i];
				var grp = c.group || "";
				if (grp) {
					if (!groupCatMap[grp]) groupCatMap[grp] = Object.create(null);
					groupCatMap[grp][c.id] = true;
					if (!seenGroup[grp]) {
						seenGroup[grp] = {
							isGroup: true, id: grp, label: c.group_zh || grp, count: 0, children: []
						};
						topItems.push(seenGroup[grp]);
					}
					seenGroup[grp].count += (c.count || 0);
					seenGroup[grp].children.push(c);
				} else {
					topItems.push({ isGroup: false, id: c.id, label: c.zh || c.id, count: c.count || 0 });
				}
			}

			var isAllTop = (activeGroup === "ALL" && activeCat === "ALL");
			var html = "<span class='ih_cat_tab " + (isAllTop ? "active" : "") + "' onclick='selectTop(\"ALL\", false);'>全部</span>";
			for (var j = 0; j < topItems.length; j++) {
				var item = topItems[j];
				var act = item.isGroup ? (activeGroup === item.id) : (activeGroup === "ALL" && activeCat === item.id);
				var arrow = item.isGroup ? " ▾" : "";
				html += "<span class='ih_cat_tab" + (act ? " active" : "") + "' data-id='" + escapeHtml(item.id) + "' onclick='selectTop(this.dataset.id, " + (item.isGroup ? "true" : "false") + ");'>" +
					escapeHtml(item.label) + arrow + "</span>";
			}
			box.innerHTML = html;

			if (activeGroup !== "ALL" && seenGroup[activeGroup]) {
				var grpObj = seenGroup[activeGroup];
				E("ih_subcats_title").innerHTML = "选择 <b>" + escapeHtml(grpObj.label) + "</b> 分类（共 " + grpObj.children.length + " 个）";
				subBox.className = "ih_subcats" + (subcatsExpanded ? " expanded" : "");
				var subHtml = "<span class='ih_subcat_tab" + (activeCat === "ALL" ? " active" : "") + "' onclick='selectSubCat(\"ALL\");'>全部</span>";
				for (var k = 0; k < grpObj.children.length; k++) {
					var sc = grpObj.children[k];
					var sAct = (activeCat === sc.id) ? " active" : "";
					subHtml += "<span class='ih_subcat_tab" + sAct + "' data-id='" + escapeHtml(sc.id) + "' onclick='selectSubCat(this.dataset.id);'>" +
						escapeHtml(sc.zh || sc.id) + "</span>";
				}
				subBox.innerHTML = subHtml;
				subPanel.style.display = "block";
				updateSubcatsToggle(grpObj.children.length);
			} else {
				subBox.innerHTML = "";
				subPanel.style.display = "none";
			}
		}

		function updateSubcatsToggle(totalCount) {
			var subBox = E("ih_subcats");
			var btn = E("ih_subcats_toggle");
			var subPanel = E("ih_subcats_panel");
			if (!subBox || !btn || !subPanel || subPanel.style.display === "none") return;
			var needsExpand = subBox.scrollHeight > 60;
			if (!needsExpand) {
				subcatsExpanded = false;
				subBox.className = "ih_subcats";
				btn.style.display = "none";
			} else {
				btn.style.display = "";
				var cnt = totalCount || Math.max(0, subBox.children.length - 1);
				btn.value = subcatsExpanded ? "收起分类" : ("展开全部 " + cnt + " 个");
			}
		}

		function scrollCats(delta) {
			var box = E("ih_cats");
			if (box) box.scrollBy({ left: delta, behavior: "smooth" });
		}

		function onCatsWheel(e) {
			var box = E("ih_cats");
			if (!box) return;
			if (Math.abs(e.deltaY) > Math.abs(e.deltaX)) {
				e.preventDefault();
				box.scrollLeft += e.deltaY;
			}
		}

		function toggleSubcatsExpand() {
			subcatsExpanded = !subcatsExpanded;
			renderCategories();
		}

		function togglePreviewShape() {
			previewRound = !previewRound;
			var grid = E("ih_icon_grid");
			var btn = E("ih_shape_btn");
			var upBox = E("ih_up_preview_box");
			if (previewRound) {
				grid.classList.add("round-preview");
				if (upBox) upBox.classList.add("round");
				btn.value = "预览: 圆形";
			} else {
				grid.classList.remove("round-preview");
				if (upBox) upBox.classList.remove("round");
				btn.value = "预览: 圆角";
			}
		}

		function onIconSearchInput() {
			var val = E("ih_icon_search").value;
			E("ih_icon_search_clear").style.display = val ? "block" : "none";
			if (searchTimer) clearTimeout(searchTimer);
			searchTimer = setTimeout(function() {
				searchTimer = null;
				renderRecommendations();
				renderIcons();
			}, 120);
		}

		function clearIconSearch() {
			if (searchTimer) { clearTimeout(searchTimer); searchTimer = null; }
			E("ih_icon_search").value = "";
			E("ih_icon_search_clear").style.display = "none";
			renderRecommendations();
			renderIcons();
		}

		function selectTop(id, isGroup) {
			if (id === "ALL") {
				activeGroup = "ALL";
				activeCat = "ALL";
			} else if (isGroup) {
				activeGroup = id;
				activeCat = "ALL";
			} else {
				activeGroup = "ALL";
				activeCat = id;
			}
			renderCategories();
			renderRecommendations();
			renderIcons();
		}

		function selectSubCat(catId) {
			activeCat = catId;
			renderCategories();
			renderRecommendations();
			renderIcons();
		}

		function renderIcons() {
			var grid = E("ih_icon_grid");
			if (!iconIndex || !Array.isArray(iconIndex.icons)) return;
			thumbFailCount = 0;
			var kw = (E("ih_icon_search").value || "").trim().toLowerCase();
			var tokens = kw ? kw.split(/\s+/) : [];
			var list = iconIndex.icons;
			var grpSet = (activeGroup !== "ALL") ? (groupCatMap[activeGroup] || {}) : null;
			filteredIcons = [];

			for (var i = 0; i < list.length; i++) {
				var ic = list[i];
				if (activeCat !== "ALL") {
					if (ic.cat !== activeCat) continue;
				} else if (grpSet) {
					if (!grpSet[ic.cat]) continue;
				}
				if (tokens.length > 0) {
					var hay = (ic.name + " " + ic.cat + " " + (ic.py || "")).toLowerCase();
					var matched = true;
					for (var t = 0; t < tokens.length; t++) {
						if (hay.indexOf(tokens[t]) === -1) { matched = false; break; }
					}
					if (!matched) continue;
				}
				filteredIcons.push({ rawIdx: i, ic: ic });
			}

			E("ih_match_count").innerText = "命中 " + filteredIcons.length + " 个";
			renderedCount = 0;
			grid.scrollTop = 0;
			if (filteredIcons.length === 0) {
				grid.innerHTML = "<div class='ih_empty'>没有匹配到相关图标，试试拼音缩写或切换分类。</div>";
				return;
			}
			grid.innerHTML = "";
			appendMoreIcons();
		}

		function onThumbError(imgEl) {
			if (!imgEl) return;
			var rel = imgEl.getAttribute("data-rel") || "";
			var curMirror = imgEl.getAttribute("data-mirror") || activeMirrorKey || "fastly";
			var triedRaw = imgEl.getAttribute("data-tried") || "";
			var triedList = triedRaw ? triedRaw.split(",") : [];
			var triedMap = Object.create(null);
			for (var t = 0; t < triedList.length; t++) {
				var tk = triedList[t].trim();
				if (tk) triedMap[tk] = true;
			}
			if (curMirror && !triedMap[curMirror]) {
				triedMap[curMirror] = true;
				triedList.push(curMirror);
			}

			var fallbacks = getThumbFallbackMirrors();
			var nextMirror = "";
			for (var i = 0; i < fallbacks.length; i++) {
				if (!triedMap[fallbacks[i]]) {
					nextMirror = fallbacks[i];
					break;
				}
			}
			if (rel && nextMirror) {
				triedList.push(nextMirror);
				imgEl.setAttribute("data-tried", triedList.join(","));
				imgEl.setAttribute("data-mirror", nextMirror);
				imgEl.src = buildAssetUrl(nextMirror, rel);
				return;
			}
			imgEl.onerror = null;
			imgEl.style.opacity = "0.55";
			imgEl.src = FALLBACK_SVG_URI;
			thumbFailCount++;
			if (!autoHealDone && thumbFailCount >= 6) {
				autoHealDone = true;
				loadIconIndex(true, { isAutoHeal: true, preferFreshOrigin: true });
			}
		}

		function appendMoreIcons() {
			if (renderedCount >= filteredIcons.length) return;
			var grid = E("ih_icon_grid");
			var oldMore = E("ih_more_wrap");
			if (oldMore && oldMore.parentNode) oldMore.parentNode.removeChild(oldMore);

			var nextEnd = Math.min(filteredIcons.length, renderedCount + ICON_PAGE_SIZE);
			var mirror = activeMirrorKey || "fastly";
			var html = [];
			for (var i = renderedCount; i < nextEnd; i++) {
				var entry = filteredIcons[i];
				var ic = entry.ic;
				var url = buildAssetUrl(mirror, ic.thumb);
				html.push(
					"<div class='ih_icon_card' title='" + escapeHtml(ic.cat + " / " + ic.name) + "' onclick='applyCatalogIcon(" + entry.rawIdx + ");'>" +
					"<div class='ih_icon_frame'><img loading='lazy' data-rel='" + escapeHtml(ic.thumb) + "' data-mirror='" + escapeHtml(mirror) + "' data-tried='" + escapeHtml(mirror) + "' src='" + escapeHtml(url) + "' onerror='onThumbError(this);' /></div>" +
					"<div class='ih_icon_name'>" + escapeHtml(ic.name) + "</div>" +
					"</div>"
				);
			}
			renderedCount = nextEnd;

			if (renderedCount < filteredIcons.length) {
				html.push(
					"<div id='ih_more_wrap' class='ih_more_wrap'>" +
					"<input type='button' class='ih_btn_mini' value='加载更多 (已显示 " + renderedCount + " / " + filteredIcons.length + ")' onclick='appendMoreIcons();' />" +
					"</div>"
				);
			}
			grid.insertAdjacentHTML("beforeend", html.join(""));
			if (renderedCount < filteredIcons.length && grid.clientHeight > 0 && grid.scrollHeight <= grid.clientHeight + 20) {
				appendMoreIcons();
			}
		}

		function onIconGridScroll() {
			var grid = E("ih_icon_grid");
			if (renderedCount < filteredIcons.length && (grid.scrollTop + grid.clientHeight >= grid.scrollHeight - 80)) {
				appendMoreIcons();
			}
		}

		function extractRecommendTokens(deviceName) {
			var raw = String(deviceName || "").trim();
			if (!raw || /^([0-9A-Fa-f]{2}[:\-]){5}[0-9A-Fa-f]{2}$/.test(raw)) {
				return { exactDot: [], noSpace: [], tokens: [] };
			}
			// Ignore generic OS/chip random hostnames like DESKTOP-7K9A2B1, android-8f3a1c2d, ESP_A1B2C3
			var low = raw.toLowerCase();
			if (/^(desktop|laptop|win|android|esp|bogon|localhost|unknown)[-_][0-9a-z]{4,}$/i.test(raw)) {
				return { exactDot: [], noSpace: [], tokens: [] };
			}

			var exactDot = [];
			var noSpace = [];
			var tokens = [];
			var seen = {};
			function pushTok(tok, weightHint) {
				if (!tok || tok.length < 2) return;
				if (!seen[tok]) {
					seen[tok] = true;
					tokens.push({ tok: tok, hint: weightHint || 0 });
				}
			}

			// Exact MiOT/IoT dot-model candidate from hyphen/underscore hostname (e.g. yeelink-light-ceiling22 -> yeelink.light.ceiling22)
			var cleanHost = low.replace(/_mi[a-z0-9]{4,}$/, "");
			if (/^[a-z0-9]+([-_][a-z0-9]+){2,}$/.test(cleanHost)) {
				var dotFull = cleanHost.replace(/[-_]+/g, ".");
				exactDot.push(dotFull);
				// Also strip trailing instance/MAC suffix if present (e.g. brand-cat-model-a1b2)
				var dotTrim = dotFull.replace(/\.[0-9a-f]{4,}$/, "");
				if (dotTrim !== dotFull && dotTrim.indexOf(".") !== -1) exactDot.push(dotTrim);
				// Brand.category prefix (e.g. yeelink.light) separates lights from gateways when exact model suffix differs
				var dotParts = dotFull.split(".");
				if (dotParts.length >= 2) {
					pushTok(dotParts[0] + "." + dotParts[1], 6);
				}
			}

			var compactAscii = low.replace(/[^a-z0-9]+/g, "");
			if (compactAscii.length >= 6 && !/^\d+$/.test(compactAscii) && !/(desktop|laptop|android)/.test(compactAscii)) {
				noSpace.push(compactAscii);
			}

			for (var key in CLIENT_ALIAS_TOKENS) {
				if (compactAscii.indexOf(key) !== -1 || low.indexOf(key) !== -1) {
					var arr = CLIENT_ALIAS_TOKENS[key];
					for (var k = 0; k < arr.length; k++) pushTok(arr[k], 0);
				}
			}

			// Only map "switch" to wall-switch ("开关") inside IoT hostnames (avoid colliding with Nintendo Switch)
			if (!/nintendo/.test(low) && /\b(?:lumi|aqara|cuco|xiaomi|mijia|yeelink|miot)[-_].*switch\b/.test(low)) {
				pushTok("开关", 4);
			}

			var asciiParts = low.split(/[^a-z0-9]+/);
			for (var i = 0; i < asciiParts.length; i++) {
				var p = asciiParts[i];
				if (!p || p.length < 2) continue;
				if (/^(wlan|dhcp|local|lan|wifi|host|desktop|laptop|android|device|unknown|bogon|\d+)$/.test(p)) continue;
				// Drop noisy random 6+ char hex/alnum tail in hostnames like chuangmi-camera-029a02 unless short model code
				if (/^[0-9a-f]{6,}$/.test(p) && !/[g-z]/.test(p)) continue;
				pushTok(p, 0);
				if (IOT_CAT_TOKENS[p]) {
					var carr = IOT_CAT_TOKENS[p];
					for (var ci = 0; ci < carr.length; ci++) pushTok(carr[ci], 3);
				}
			}

			// Strip common Chinese room/connection prefixes before 2-gram extraction
			var cjkCleaned = raw.replace(/(客厅|主卧|次卧|卧室|书房|厨房|卫生间|洗手间|阳台|餐厅|玄关|走廊|门口|书桌|桌面|有线|无线|台式|笔记本)/g, " ");
			var cjkMatches = cjkCleaned.match(/[\u4e00-\u9fa5]{2,8}/g);
			if (cjkMatches) {
				for (var j = 0; j < cjkMatches.length; j++) {
					var seg = cjkMatches[j];
					pushTok(seg, 0);
					if (seg.length > 2) {
						for (var s = 0; s <= seg.length - 2 && s < 6; s++) {
							pushTok(seg.slice(s, s + 2), 0);
						}
					}
				}
			}
			return { exactDot: exactDot, noSpace: noSpace, tokens: tokens };
		}

		function renderRecommendations() {
			var bar = E("ih_rec_bar");
			if (!bar) return;
			var searchVal = (E("ih_icon_search").value || "").trim();
			if (searchVal || activeGroup !== "ALL" || activeCat !== "ALL" || !iconIndex || !Array.isArray(iconIndex.icons) || !selectedMac) {
				bar.style.display = "none";
				bar.innerHTML = "";
				return;
			}
			var target = getSelectedClient();
			if (!target) {
				bar.style.display = "none";
				bar.innerHTML = "";
				return;
			}

			var exactDot = [];
			var noSpace = [];
			var tokens = [];
			var dotSeen = {}, nsSeen = {}, tokSeen = {};
			function mergeFrom(src) {
				var res = extractRecommendTokens(src);
				for (var a = 0; a < res.exactDot.length; a++) {
					if (!dotSeen[res.exactDot[a]]) { dotSeen[res.exactDot[a]] = true; exactDot.push(res.exactDot[a]); }
				}
				for (var b = 0; b < res.noSpace.length; b++) {
					if (!nsSeen[res.noSpace[b]]) { nsSeen[res.noSpace[b]] = true; noSpace.push(res.noSpace[b]); }
				}
				for (var c = 0; c < res.tokens.length; c++) {
					var item = res.tokens[c];
					if (!tokSeen[item.tok]) { tokSeen[item.tok] = true; tokens.push(item); }
				}
			}
			mergeFrom(target.name);
			if (target.hostname && target.hostname !== target.name) {
				mergeFrom(target.hostname);
			}
			if (exactDot.length === 0 && noSpace.length === 0 && tokens.length === 0) {
				bar.style.display = "none";
				bar.innerHTML = "";
				return;
			}

			var scored = [];
			var list = iconIndex.icons;
			for (var i = 0; i < list.length; i++) {
				var ic = list[i];
				var nameLow = (ic.name || "").toLowerCase();
				var nameNoSpace = nameLow.replace(/[^a-z0-9\u4e00-\u9fa5]+/g, "");
				var hayLow = nameLow + " " + (ic.cat || "").toLowerCase() + " " + (ic.py || "").toLowerCase();
				var score = 0;

				for (var d = 0; d < exactDot.length; d++) {
					if (nameLow.indexOf(exactDot[d]) !== -1) score += 20;
				}
				for (var n = 0; n < noSpace.length; n++) {
					if (nameNoSpace.indexOf(noSpace[n]) !== -1) score += 10;
				}
				for (var t = 0; t < tokens.length; t++) {
					var tok = tokens[t].tok;
					var hint = tokens[t].hint;
					if (nameLow.indexOf(tok) !== -1) {
						if (hint > 0) {
							score += hint;
						} else if (EDITION_TIE_TOKENS[tok]) {
							score += 1;
						} else if (GENERIC_BRAND_TOKENS[tok]) {
							score += 2;
						} else if (/[a-z]/.test(tok) && /\d/.test(tok)) {
							score += 8;
						} else {
							score += (tok.length >= 4 ? 5 : 3);
						}
					} else if (hayLow.indexOf(tok) !== -1) {
						score += 1;
					}
				}
				if (score > 0) scored.push({ rawIdx: i, ic: ic, score: score });
			}

			if (scored.length === 0) {
				bar.style.display = "none";
				bar.innerHTML = "";
				return;
			}
			scored.sort(function(a, b) {
				if (b.score !== a.score) return b.score - a.score;
				return a.ic.name.length - b.ic.name.length;
			});

			// Deduplicate color variants like "iPhone 17 Pro (星宇橙)" so Top 6 covers distinct models
			var picked = [];
			var seenModels = {};
			for (var p = 0; p < scored.length && picked.length < 6; p++) {
				var cand = scored[p];
				var baseModel = String(cand.ic.name || "").replace(/\s*\([^)]*\)\s*$/, "").trim().toLowerCase();
				if (baseModel && seenModels[baseModel]) continue;
				if (baseModel) seenModels[baseModel] = true;
				picked.push(cand);
			}

			var mirror = activeMirrorKey || "fastly";
			var html = "<span class='ih_rec_label'>猜你想用:</span>";
			for (var k = 0; k < picked.length; k++) {
				var item = picked[k];
				var url = buildAssetUrl(mirror, item.ic.thumb);
				html += "<span class='ih_rec_chip' title='" + escapeHtml(item.ic.cat + " / " + item.ic.name) + "' onclick='applyCatalogIcon(" + item.rawIdx + ");'>" +
					"<img src='" + escapeHtml(url) + "' data-rel='" + escapeHtml(item.ic.thumb) + "' data-mirror='" + escapeHtml(mirror) + "' data-tried='" + escapeHtml(mirror) + "' onerror='onThumbError(this);' />" +
					"<span>" + escapeHtml(item.ic.name) + "</span></span>";
			}
			bar.innerHTML = html;
			bar.style.display = "flex";
		}

		function getClientByMac(mac) {
			if (!mac) return null;
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].mac === mac) return clientsList[i];
			}
			return null;
		}

		function getSelectedClient() {
			return getClientByMac(selectedMac);
		}

		function ipToNum(ip) {
			if (!ip || ip === "-") return 4294967296;
			var m = String(ip).trim().match(/^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$/);
			if (!m) return 4294967296;
			var a = parseInt(m[1], 10), b = parseInt(m[2], 10), c = parseInt(m[3], 10), d = parseInt(m[4], 10);
			if (a > 255 || b > 255 || c > 255 || d > 255) return 4294967296;
			return (a * 16777216) + (b * 65536) + (c * 256) + d;
		}

		function refreshClients() {
			var seq = ++clientsLoadSeq;
			var prevUriMap = Object.create(null);
			for (var u = 0; u < clientsList.length; u++) {
				if (clientsList[u].iconUri) prevUriMap[clientsList[u].mac] = clientsList[u].iconUri;
			}
			if (clientsList.length === 0) {
				E("ih_client_list").innerHTML = "<div class='ih_empty'>正在读取客户端列表...</div>";
			}
			var reqId = makeReqId();
			callApi(["list_clients", reqId], {}, 8000, function(res) {
				if (seq !== clientsLoadSeq) return;
				if (res !== "OK") {
					if (clientsList.length === 0) {
						E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备列表失败: " + escapeHtml(res || "未知错误") + "</div>";
					} else {
						showToast("刷新设备列表失败: " + (res || "未知错误"), "err");
					}
					return;
				}
				fetchTempText("iconhub_clients_" + reqId + ".txt", 8000, function(txt) {
					if (seq !== clientsLoadSeq) return;
					clientsList = [];
					var lines = txt ? txt.split(/\r?\n/) : [];
					for (var i = 0; i < lines.length; i++) {
						var line = lines[i];
						if (!line) continue;
						var p = line.split("|");
						if (p.length < 5 || !/^[0-9A-F]{12}$/.test(p[0])) continue;
						var ipVal = (p[1] || "").trim() || "-";
						var isStatic = false, staticIp = "-", hn = "", nm = "";
						if (p.length >= 8) {
							isStatic = (p[4] === "1");
							staticIp = (p[5] || "").trim() || "-";
							hn = (p[6] || "").trim();
							if (hn === "-") hn = "";
							nm = p.slice(7).join("|");
						} else if (p.length >= 7) {
							isStatic = (p[4] === "1");
							staticIp = (p[5] || "").trim() || "-";
							nm = p.slice(6).join("|");
						} else {
							nm = p.slice(4).join("|");
						}
						var hasIcon = (p[3] === "1");
						clientsList.push({
							mac: p[0],
							ip: ipVal,
							online: (p[2] === "1" && ipVal !== "-" && ipVal !== "0.0.0.0"),
							hasIcon: hasIcon,
							isStatic: isStatic,
							staticIp: staticIp,
							hostname: hn,
							name: nm || formatMac(p[0]),
							iconUri: (hasIcon && prevUriMap[p[0]]) ? prevUriMap[p[0]] : ""
						});
					}
					clientsList.sort(function(a, b) {
						var ia = ipToNum(a.ip);
						var ib = ipToNum(b.ip);
						if (ia !== ib) return ia - ib;
						if (a.online !== b.online) return a.online ? -1 : 1;
						return a.mac < b.mac ? -1 : (a.mac > b.mac ? 1 : 0);
					});
					if ((!selectedMac || !getSelectedClient()) && clientsList.length > 0) {
						selectedMac = clientsList[0].mac;
					}
					renderClients();
					renderRecommendations();
					loadAllExistingClientIcons(seq);
				}, function(err) {
					if (seq !== clientsLoadSeq) return;
					if (clientsList.length === 0) {
						E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备缓存失败: " + escapeHtml(err) + "</div>";
					} else {
						showToast("读取设备缓存失败: " + err, "err");
					}
				});
			}, function(err) {
				if (seq !== clientsLoadSeq) return;
				if (clientsList.length === 0) {
					E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备列表失败: " + escapeHtml(err) + "</div>";
				} else {
					showToast("读取设备列表失败: " + err, "err");
				}
			});
		}

		function onClientSearchInput() {
			var val = E("ih_client_search").value;
			E("ih_client_search_clear").style.display = val ? "block" : "none";
			renderClients();
		}

		function clearClientSearch() {
			E("ih_client_search").value = "";
			E("ih_client_search_clear").style.display = "none";
			renderClients();
		}

		function setClientFilter(mode) {
			clientFilterMode = mode || "all";
			renderClients();
		}

		function renderClientFilterBar() {
			var cntAll = clientsList.length, cntOn = 0, cntSet = 0, cntUnset = 0;
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].online) cntOn++;
				if (clientsList[i].hasIcon) cntSet++;
				else cntUnset++;
			}
			var items = [
				{ id: "all", label: "全部 " + cntAll },
				{ id: "online", label: "在线 " + cntOn },
				{ id: "has_icon", label: "已设 " + cntSet },
				{ id: "no_icon", label: "未设 " + cntUnset }
			];
			var html = [];
			for (var j = 0; j < items.length; j++) {
				var it = items[j];
				html.push(
					"<span class='ih_cfilter" + (clientFilterMode === it.id ? " active" : "") + "' onclick='setClientFilter(\"" + it.id + "\");'>" +
					escapeHtml(it.label) + "</span>"
				);
			}
			E("ih_client_filters").innerHTML = html.join("");
		}

		function renderClients() {
			renderClientFilterBar();
			var box = E("ih_client_list");
			var kw = (E("ih_client_search").value || "").trim().toLowerCase();
			var html = [];

			for (var i = 0; i < clientsList.length; i++) {
				var c = clientsList[i];
				if (clientFilterMode === "online" && !c.online) continue;
				if (clientFilterMode === "has_icon" && !c.hasIcon) continue;
				if (clientFilterMode === "no_icon" && c.hasIcon) continue;

				var macFmt = formatMac(c.mac);
				if (kw) {
					var hay = (c.name + " " + (c.hostname || "") + " " + c.ip + " " + macFmt + " " + c.mac).toLowerCase();
					if (hay.indexOf(kw) === -1) continue;
				}
				var actCls = (c.mac === selectedMac) ? " active" : "";
				var dotCls = c.online ? "ih_dot_on" : "ih_dot_off";
				var thumbCls = c.iconUri ? " has-img" : "";
				var thumbHtml = c.iconUri
					? "<img src='" + escapeHtml(c.iconUri) + "' />"
					: (c.hasIcon ? "..." : "默认");
				var staticHtml = c.isStatic ? "<span class='ih_static_tag' title='已启用 DHCP 静态绑定'>静态</span>" : "";
				var ipText = (c.ip && c.ip !== "-") ? c.ip : "未分配 IP";
				html.push(
					"<div class='ih_client_item" + actCls + "' data-mac='" + c.mac + "' onclick='selectClient(\"" + c.mac + "\");'>" +
					"<div class='ih_client_thumb" + thumbCls + "' id='ih_cthumb_" + c.mac + "'>" + thumbHtml + "</div>" +
					"<div class='ih_client_meta'>" +
					"<div class='ih_client_name'><span class='ih_dot " + dotCls + "'></span>" + escapeHtml(c.name) + "</div>" +
					"<div class='ih_client_sub' title='MAC: " + macFmt + "'>" + escapeHtml(ipText) + staticHtml + "</div>" +
					"</div></div>"
				);
			}
			box.innerHTML = html.length ? html.join("") : "<div class='ih_empty'>无匹配设备</div>";
			updateSelectedBar();
		}

		function selectClient(mac) {
			if (selectedMac === mac) return;
			selectedMac = mac;
			var box = E("ih_client_list");
			if (box) {
				var items = box.getElementsByClassName("ih_client_item");
				for (var i = 0; i < items.length; i++) {
					var el = items[i];
					if (el.getAttribute("data-mac") === mac) el.classList.add("active");
					else el.classList.remove("active");
				}
			}
			updateSelectedBar();
			renderRecommendations();
		}

		function updateSelectedBar() {
			var bar = E("ih_selected_info");
			var targetNameEl = E("ih_target_name");
			var targetAvatarEl = E("ih_target_avatar");
			var editBtnTop = E("ih_edit_btn_top");
			var delBtnTop = E("ih_del_btn_top");
			var target = getSelectedClient();

			var onlineCnt = 0, iconCnt = 0;
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].online) onlineCnt++;
				if (clientsList[i].hasIcon) iconCnt++;
			}
			bar.innerHTML = "在线 <b>" + onlineCnt + "</b> · 已设图标 <b>" + iconCnt + "</b>/" + clientsList.length;

			if (!target) {
				targetAvatarEl.className = "ih_target_avatar";
				targetAvatarEl.innerHTML = "无";
				targetNameEl.innerHTML = "请先在左侧选择一台设备";
				targetNameEl.title = "";
				editBtnTop.style.display = "none";
				delBtnTop.style.display = "none";
				return;
			}
			if (target.iconUri) {
				targetAvatarEl.className = "ih_target_avatar has-img";
				targetAvatarEl.innerHTML = "<img src='" + escapeHtml(target.iconUri) + "' />";
			} else {
				targetAvatarEl.className = "ih_target_avatar";
				targetAvatarEl.innerHTML = target.hasIcon ? "..." : "默";
			}
			var dotCls = target.online ? "ih_dot_on" : "ih_dot_off";
			var staticBadge = target.isStatic ? " <span class='ih_static_tag'>静态</span>" : "";
			targetNameEl.title = target.name + " · " + target.ip + " · " + formatMac(target.mac);
			targetNameEl.innerHTML = "<span class='ih_dot " + dotCls + "'></span><b>" +
				escapeHtml(target.name) + "</b>" + staticBadge;
			editBtnTop.style.display = "";
			delBtnTop.style.display = target.hasIcon ? "" : "none";
		}

		function loadAllExistingClientIcons(reqSeq) {
			var seq = (typeof reqSeq === "number") ? reqSeq : clientsLoadSeq;
			var needAny = false;
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].hasIcon && !clientsList[i].iconUri) {
					needAny = true;
					break;
				}
			}
			if (!needAny) return;

			var reqId = makeReqId();
			callApi(["get_all_client_icons", reqId], {}, 10000, function(res) {
				if (seq !== clientsLoadSeq || res !== "OK") return;
				fetchTempText("iconhub_icons_" + reqId + ".txt", 10000, function(txt) {
					if (seq !== clientsLoadSeq) return;
					var uriMap = {};
					var lines = txt ? txt.split(/\r?\n/) : [];
					for (var k = 0; k < lines.length; k++) {
						var ln = lines[k];
						if (!ln) continue;
						var sep = ln.indexOf("|");
						if (sep <= 0) continue;
						var mac = ln.slice(0, sep).trim();
						var uri = ln.slice(sep + 1).trim();
						if (uri.indexOf("data:image/") === 0) uriMap[mac] = uri;
					}
					for (var i = 0; i < clientsList.length; i++) {
						var c = clientsList[i];
						if (uriMap[c.mac]) {
							c.iconUri = uriMap[c.mac];
							var box = E("ih_cthumb_" + c.mac);
							if (box) {
								box.classList.add("has-img");
								box.innerHTML = "<img src='" + escapeHtml(c.iconUri) + "' />";
							}
						}
					}
					updateSelectedBar();
				});
			});
		}

		// 不透明底色图（如 #F3F3F5 实物图）优先导为 JPEG 以缩减 JFFS 体积；带透明像素的图标保持 PNG
		function encodeImageElementToDataUri(img, targetSize, opts) {
			var size = parseInt(targetSize, 10) || 128;
			var canvas = document.createElement("canvas");
			canvas.width = size;
			canvas.height = size;
			var ctx = canvas.getContext("2d");

			var iw = img.naturalWidth || img.width || size;
			var ih = img.naturalHeight || img.height || size;
			var fillBg = (opts && opts.fillBg) ? opts.fillBg : "";
			var fillRatio = (opts && opts.fillRatio) ? opts.fillRatio : 1.0;

			if (fillBg) {
				ctx.fillStyle = fillBg;
				ctx.fillRect(0, 0, size, size);
			} else {
				ctx.clearRect(0, 0, size, size);
			}

			var boxSize = size * fillRatio;
			var scale = Math.min(boxSize / iw, boxSize / ih);
			var dw = Math.max(1, Math.round(iw * scale));
			var dh = Math.max(1, Math.round(ih * scale));
			var dx = Math.floor((size - dw) / 2);
			var dy = Math.floor((size - dh) / 2);
			ctx.drawImage(img, dx, dy, dw, dh);

			var hasAlpha = false;
			if (!fillBg) {
				try {
					var px = ctx.getImageData(0, 0, size, size).data;
					for (var p = 3; p < px.length; p += 4) {
						if (px[p] < 250) { hasAlpha = true; break; }
					}
				} catch (e) {
					hasAlpha = true;
				}
			}

			if (!hasAlpha) {
				var jpgUri = canvas.toDataURL("image/jpeg", 0.88);
				if (jpgUri.length > 60000) jpgUri = canvas.toDataURL("image/jpeg", 0.75);
				if (jpgUri.length > 60000 && size > 96) return encodeImageElementToDataUri(img, 96, opts);
				return jpgUri;
			}

			var pngUri = canvas.toDataURL("image/png");
			if (pngUri.length > 60000 && size > 96) return encodeImageElementToDataUri(img, 96, opts);
			return pngUri;
		}

		function detectMimeFromB64(b64) {
			if (b64.indexOf("iVBOR") === 0) return "image/png";
			if (b64.indexOf("/9j/") === 0) return "image/jpeg";
			if (b64.indexOf("UklGR") === 0) return "image/webp";
			return "image/png";
		}

		function applyCatalogIcon(iconIdx) {
			if (applyBusy) return;
			var targetMac = selectedMac;
			if (!targetMac) {
				showToast("请先在左侧点击选择一台设备", "err");
				return;
			}
			var ic = iconIndex && iconIndex.icons[iconIdx];
			if (!ic) return;

			var imgUrl = buildAssetUrl(activeMirrorKey || "fastly", ic.thumb);
			pendingApplyIcon = { iconIdx: iconIdx, ic: ic, imgUrl: imgUrl, targetMac: targetMac };

			var target = getSelectedClient();
			var mirror = activeMirrorKey || "fastly";
			var pBox = E("ih_apply_preview_box");
			if (pBox) pBox.className = "ih_apply_preview_box" + (previewRound ? " round" : "");
			var pImg = E("ih_apply_preview_img");
			if (pImg) {
				pImg.style.opacity = "";
				pImg.onerror = function() { onThumbError(this); };
				pImg.setAttribute("data-rel", ic.thumb || "");
				pImg.setAttribute("data-mirror", mirror);
				pImg.setAttribute("data-tried", mirror);
				pImg.src = imgUrl;
			}

			E("ih_apply_target_name").innerText = target ? (target.name || formatMac(target.mac)) : formatMac(targetMac);
			var metaParts = [];
			if (target && target.hostname && target.hostname !== target.name) {
				metaParts.push("主机名: " + target.hostname);
			}
			if (target && target.ip && target.ip !== "-") {
				metaParts.push("IP: " + target.ip);
			}
			metaParts.push("MAC: " + formatMac(target ? target.mac : targetMac));
			E("ih_apply_target_meta").innerText = metaParts.join(" · ");

			// Prefill router device name with catalog icon name (strip firmware-disallowed characters only)
			var preName = String(ic.name || "").replace(/[<>"'\\;|]/g, "").trim();
			E("ih_apply_name").value = preName;
			onApplyNameInput();
			showApplyErr("");
			E("ih_apply_modal").style.display = "flex";
		}

		function closeApplyIconModal() {
			E("ih_apply_modal").style.display = "none";
			pendingApplyIcon = null;
			showApplyErr("");
		}

		function showApplyErr(msg) {
			var box = E("ih_apply_err");
			if (!box) return;
			if (msg) {
				box.innerText = msg;
				box.style.display = "block";
			} else {
				box.innerText = "";
				box.style.display = "none";
			}
		}

		function onApplyNameInput() {
			var val = (E("ih_apply_name").value || "").trim();
			var b = utf8ByteLen(val);
			var cnt = E("ih_apply_name_cnt");
			if (cnt) {
				cnt.innerText = b + " / 32 字节";
				cnt.style.color = (b > 32) ? "#f87171" : "";
			}
			showApplyErr("");
		}

		function confirmApplyCatalogIcon(alsoRename) {
			if (applyBusy || !pendingApplyIcon || !pendingApplyIcon.targetMac) return;
			var ic = pendingApplyIcon.ic;
			var imgUrl = pendingApplyIcon.imgUrl;
			var newName = "";
			if (alsoRename) {
				newName = (E("ih_apply_name").value || "").trim();
				if (!newName) {
					showApplyErr("请输入要应用的设备名称，或点击「仅应用图标」");
					return;
				}
				if (/[<>"'\\;|]/.test(newName)) {
					showApplyErr("设备名称不能包含 < > \" ' \\ ; | 等特殊字符");
					return;
				}
				if (utf8ByteLen(newName) > 32) {
					showApplyErr("设备名称超过 32 字节限制（当前 " + utf8ByteLen(newName) + " 字节），请精简后应用");
					return;
				}
			}

			var targetMac = pendingApplyIcon.targetMac;
			var effectiveMirror = activeMirrorKey || "fastly";
			var pImg = E("ih_apply_preview_img");
			if (pImg) {
				var pm = pImg.getAttribute("data-mirror");
				if (pm && pImg.src && pImg.src !== FALLBACK_SVG_URI) {
					effectiveMirror = pm;
					imgUrl = buildAssetUrl(effectiveMirror, ic.thumb);
				}
			}
			var targetSize = parseInt(E("ih_icon_size").value, 10) || 128;
			closeApplyIconModal();
			executeApplyCatalogIcon(ic, imgUrl, targetMac, targetSize, newName, effectiveMirror);
		}

		function executeApplyCatalogIcon(ic, imgUrl, targetMac, targetSize, newName, effectiveMirror) {
			var usedMirror = effectiveMirror || activeMirrorKey || "fastly";
			var proxyUrl = (usedMirror === "custom") ? buildAssetUrl("ghfast", ic.thumb) : imgUrl;
			var onDone = newName ? function(kb) {
				renameClientAfterIcon(targetMac, newName, ic.name, kb);
			} : null;

			applyBusy = true;
			showToast("正在编码并应用「" + ic.name + "」...", "info");

			var img = new Image();
			img.crossOrigin = "anonymous";
			img.onload = function() {
				try {
					var dataUri = encodeImageElementToDataUri(img, targetSize);
					submitIconToRouter(targetMac, dataUri, ic.name, onDone);
				} catch (e) {
					fallbackProxyAndApply(proxyUrl, targetMac, targetSize, ic.name, onDone);
				}
			};
			img.onerror = function() {
				fallbackProxyAndApply(proxyUrl, targetMac, targetSize, ic.name, onDone);
			};
			img.src = imgUrl;
		}

		function renameClientAfterIcon(targetMac, newName, iconName, kb) {
			showToast("图标已写入，正在同步修改设备名为「" + newName + "」...", "info");
			var reqId = makeReqId();
			callApi(["prepare_client_meta", reqId, targetMac], {
				"iconhub_edit_name_set": "1",
				"iconhub_edit_name_b64": utf8ToB64(newName),
				"iconhub_edit_dhcp_mode": "keep",
				"iconhub_edit_dhcp_ip": ""
			}, 10000, function(res) {
				if (res !== "OK") {
					applyBusy = false;
					showToast("图标已应用，但修改设备名称失败: " + mapMetaErrorText(res), "err");
					return;
				}
				fetchTempText("iconhub_meta_" + reqId + ".txt", 8000, function(txt) {
					var meta = parseMetaLines(txt);
					if (meta.CUSTOM_CHANGED !== "1") {
						applyBusy = false;
						refreshClients();
						showToast("已将「" + iconName + "」(" + kb + "KB) 与名称「" + newName + "」应用到 " + formatMac(targetMac) + "。", "ok");
						return;
					}
					var rawC = meta.CUSTOM_LIST_B64 || "";
					var decC = b64ToUtf8(rawC);
					if (rawC && !decC) {
						applyBusy = false;
						showToast("图标已应用，但解码设备名称列表失败，名称未写入。", "err");
						return;
					}
					nativeApplyUserIcon({
						"action_mode": "apply",
						"custom_clientlist": decC
					}, function(resApply) {
						applyBusy = false;
						if (resApply && String(resApply.modify) === "0") {
							showToast("图标已应用，但路由器拒绝写入设备名称（可能超出列表长度上限）。", "err");
							return;
						}
						refreshClients();
						showToast("已应用「" + iconName + "」(" + kb + "KB) 并将设备改名为「" + newName + "」。", "ok");
					}, function(err) {
						applyBusy = false;
						showToast("图标已应用，但写入设备名称失败: " + err, "err");
					});
				}, function(err) {
					applyBusy = false;
					showToast("图标已应用，但读取名称校验结果失败: " + err, "err");
				});
			}, function(err) {
				applyBusy = false;
				showToast("图标已应用，但修改名称请求失败: " + err, "err");
			});
		}

		function fallbackProxyAndApply(imgUrl, targetMac, targetSize, iconName, onDone) {
			showToast("直连跨域受限，正在通过路由器中转拉取「" + iconName + "」...", "info");
			var reqId = makeReqId();
			callApi(["proxy_fetch", reqId], { "iconhub_proxy_url": imgUrl }, 18000, function(res) {
				if (res !== "OK") {
					applyBusy = false;
					showToast("路由器中转拉取失败: " + (res || "未知错误"), "err");
					return;
				}
				fetchTempText("iconhub_proxy_" + reqId + ".txt", 8000, function(rawB64) {
					rawB64 = (rawB64 || "").trim();
					if (!rawB64) {
						applyBusy = false;
						showToast("中转图片内容为空", "err");
						return;
					}
					var dataUri = "data:" + detectMimeFromB64(rawB64) + ";base64," + rawB64;
					var localImg = new Image();
					localImg.onload = function() {
						try {
							var outUri = encodeImageElementToDataUri(localImg, targetSize);
							submitIconToRouter(targetMac, outUri, iconName, onDone);
						} catch (e) {
							applyBusy = false;
							showToast("图片 Canvas 处理失败: " + e.message, "err");
						}
					};
					localImg.onerror = function() {
						applyBusy = false;
						showToast("无法解码中转获取的图片数据", "err");
					};
					localImg.src = dataUri;
				}, function(err) {
					applyBusy = false;
					showToast("读取中转图片失败: " + err, "err");
				});
			}, function(err) {
				applyBusy = false;
				showToast("中转请求失败: " + err, "err");
			});
		}

		function triggerLocalUpload() {
			if (applyBusy) return;
			if (!selectedMac) {
				showToast("请先在左侧点击选择一台设备", "err");
				return;
			}
			uploadTargetMac = selectedMac;
			var inp = E("ih_local_file");
			inp.value = "";
			inp.click();
		}

		function onLocalFileChange(inputEl) {
			var file = inputEl && inputEl.files && inputEl.files[0];
			if (!file) return;
			var targetMac = uploadTargetMac || selectedMac;
			uploadTargetMac = targetMac;
			uploadFileName = (file.name || "本地图标").replace(/\.[^.]+$/, "");
			var reader = new FileReader();
			reader.onload = function(ev) {
				var img = new Image();
				img.onload = function() {
					uploadImageEl = img;
					uploadTargetMac = targetMac;
					var target = null;
					for (var i = 0; i < clientsList.length; i++) {
						if (clientsList[i].mac === targetMac) {
							target = clientsList[i];
							break;
						}
					}
					E("ih_up_target_label").innerText = target
						? (target.name + " (" + formatMac(target.mac) + ")")
						: formatMac(targetMac);
					E("ih_up_fill_bg").checked = true;
					E("ih_up_scale").value = "78";
					E("ih_up_scale_val").innerText = "78%";
					if (previewRound) E("ih_up_preview_box").classList.add("round");
					else E("ih_up_preview_box").classList.remove("round");
					updateUploadPreview();
					E("ih_upload_modal").style.display = "flex";
				};
				img.onerror = function() {
					showToast("无法识别所选图片文件格式", "err");
				};
				img.src = ev.target.result;
			};
			reader.readAsDataURL(file);
		}

		function updateUploadPreview() {
			if (!uploadImageEl) return;
			var canvas = E("ih_up_canvas");
			var ctx = canvas.getContext("2d");
			var fill = E("ih_up_fill_bg").checked;
			var scalePct = parseInt(E("ih_up_scale").value, 10) || 78;
			E("ih_up_scale_val").innerText = scalePct + "%";

			var size = 128;
			if (fill) {
				ctx.fillStyle = "#F3F3F5";
				ctx.fillRect(0, 0, size, size);
			} else {
				ctx.clearRect(0, 0, size, size);
			}

			var iw = uploadImageEl.naturalWidth || uploadImageEl.width || size;
			var ih = uploadImageEl.naturalHeight || uploadImageEl.height || size;
			var box = size * (scalePct / 100);
			var s = Math.min(box / iw, box / ih);
			var dw = Math.max(1, Math.round(iw * s));
			var dh = Math.max(1, Math.round(ih * s));
			ctx.drawImage(uploadImageEl, Math.floor((size - dw) / 2), Math.floor((size - dh) / 2), dw, dh);
		}

		function closeUploadModal() {
			E("ih_upload_modal").style.display = "none";
			uploadImageEl = null;
			uploadTargetMac = "";
		}

		function ipToUint32(ip) {
			var m = String(ip || "").trim().match(/^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$/);
			if (!m) return null;
			var a = parseInt(m[1], 10), b = parseInt(m[2], 10), c = parseInt(m[3], 10), d = parseInt(m[4], 10);
			if (a > 255 || b > 255 || c > 255 || d > 255) return null;
			return (((a * 16777216) + (b * 65536) + (c * 256) + d) >>> 0);
		}

		function validateLanStaticIp(ip, excludeMac) {
			var ipStr = String(ip || "").trim();
			var ipU = ipToUint32(ipStr);
			if (ipU === null) return "请输入合法的 IPv4 地址，例如 192.168.50.28";
			var firstOct = (ipU >>> 24) & 255;
			if (firstOct === 0 || firstOct === 127 || firstOct >= 224) {
				return "请输入合法的局域网单播 IPv4 地址";
			}
			if (lanInfo.ip) {
				var lanU = ipToUint32(lanInfo.ip);
				var maskU = ipToUint32(lanInfo.mask || "255.255.255.0");
				if (lanU !== null && maskU !== null) {
					var netU = (lanU & maskU) >>> 0;
					var ipNetU = (ipU & maskU) >>> 0;
					var bcastU = (netU | ((~maskU) >>> 0)) >>> 0;
					if (ipNetU !== netU) return "绑定 IP 必须与路由器主网段 (" + lanInfo.ip + ") 一致";
					if (ipU === lanU || ipU === netU || ipU === bcastU) return "不能绑定路由器网关、网络地址或广播地址";
				}
			}
			for (var i = 0; i < clientsList.length; i++) {
				var c = clientsList[i];
				if (c.mac !== excludeMac && c.isStatic && c.staticIp === ipStr) {
					return "该 IP 已被 " + c.name + " (" + formatMac(c.mac) + ") 静态绑定";
				}
			}
			return "";
		}

		function showEditErr(msg) {
			var el = E("ih_edit_err");
			if (!msg) {
				el.style.display = "none";
				el.innerText = "";
			} else {
				el.style.display = "block";
				el.innerText = msg;
			}
		}

		function openEditClientModal() {
			if (applyBusy) return;
			var target = getSelectedClient();
			if (!target) {
				showToast("请先在左侧点击选择一台设备", "err");
				return;
			}
			editTargetMac = target.mac;
			var macFmt = formatMac(target.mac);
			var metaRows = [
				"<div class='ih_meta_row'><span class='ih_meta_k'>MAC 地址</span><span class='ih_meta_v'>" + macFmt + "</span></div>"
			];
			if (target.hostname && target.hostname !== target.name) {
				metaRows.push(
					"<div class='ih_meta_row'><span class='ih_meta_k'>原始主机名</span><span class='ih_meta_v'>" +
					escapeHtml(target.hostname) + "</span></div>"
				);
			}
			if (target.isStatic && target.staticIp && target.staticIp !== "-") {
				if (target.ip === target.staticIp) {
					metaRows.push(
						"<div class='ih_meta_row'><span class='ih_meta_k'>当前 IP</span><span class='ih_meta_v'>" +
						escapeHtml(target.ip) + "<span class='ih_meta_badge ih_meta_badge_ok'>已静态绑定</span></span></div>"
					);
				} else {
					metaRows.push(
						"<div class='ih_meta_row'><span class='ih_meta_k'>当前 IP</span><span class='ih_meta_v'>" +
						escapeHtml(target.ip) + "</span></div>"
					);
					metaRows.push(
						"<div class='ih_meta_row'><span class='ih_meta_k'>静态绑定</span><span class='ih_meta_v'>" +
						escapeHtml(target.staticIp) + "<span class='ih_meta_badge ih_meta_badge_warn'>待续租生效</span></span></div>"
					);
				}
			} else {
				metaRows.push(
					"<div class='ih_meta_row'><span class='ih_meta_k'>当前 IP</span><span class='ih_meta_v'>" +
					escapeHtml(target.ip) + "<span class='ih_meta_badge ih_meta_badge_dyn'>动态分配</span></span></div>"
				);
			}
			E("ih_edit_meta").innerHTML = metaRows.join("");

			editOrigNameInput = (target.name === macFmt) ? "" : target.name;
			E("ih_edit_name").value = editOrigNameInput;
			onEditNameInput();

			var isRouterMode = (!lanInfo.swMode || lanInfo.swMode === "1");
			var dhcpChk = E("ih_edit_dhcp_enable");
			var dhcpIpInput = E("ih_edit_dhcp_ip");
			dhcpChk.disabled = !isRouterMode;
			dhcpChk.checked = isRouterMode && !!target.isStatic;

			var prefillIp = (target.staticIp && target.staticIp !== "-")
				? target.staticIp
				: ((target.ip && target.ip !== "-" && target.ip !== "0.0.0.0") ? target.ip : "");
			dhcpIpInput.value = dhcpChk.checked ? prefillIp : "";
			dhcpIpInput.disabled = !dhcpChk.checked;

			if (!isRouterMode) {
				E("ih_edit_dhcp_hint").innerText = "当前路由器工作在非主路由模式（AP/中继），不支持主网络 DHCP 静态绑定。";
			} else {
				var segHint = lanInfo.ip ? ("主网段 " + lanInfo.ip + " / " + (lanInfo.mask || "255.255.255.0") + "；") : "";
				E("ih_edit_dhcp_hint").innerText = segHint + "仅平滑重载 dnsmasq，不会断网；更改新 IP 后设备下次续租或重连生效。";
			}
			E("ih_edit_save_btn").disabled = false;
			showEditErr("");
			E("ih_edit_modal").style.display = "flex";
		}

		function closeEditClientModal() {
			E("ih_edit_modal").style.display = "none";
			editTargetMac = "";
			showEditErr("");
		}

		function onEditNameInput() {
			var val = E("ih_edit_name").value || "";
			var trimmed = val.trim();
			var bytes = utf8ByteLen(trimmed);
			var cntEl = E("ih_edit_name_cnt");
			cntEl.innerText = bytes + " / 32 字节";
			cntEl.style.color = (bytes > 32) ? "#ef4444" : "var(--ih-text-muted)";
			showEditErr("");
		}

		function onEditDhcpToggle() {
			var chk = E("ih_edit_dhcp_enable").checked;
			var ipInput = E("ih_edit_dhcp_ip");
			ipInput.disabled = !chk;
			if (chk && !ipInput.value.trim()) {
				var target = getClientByMac(editTargetMac || selectedMac);
				if (target) {
					var cand = (target.staticIp && target.staticIp !== "-") ? target.staticIp : target.ip;
					if (cand && cand !== "-" && cand !== "0.0.0.0") ipInput.value = cand;
				}
			}
			showEditErr("");
		}

		function parseMetaLines(txt) {
			var out = {};
			var lines = String(txt || "").split(/\r?\n/);
			for (var i = 0; i < lines.length; i++) {
				var ln = lines[i];
				if (!ln) continue;
				var eq = ln.indexOf("=");
				if (eq <= 0) continue;
				out[ln.slice(0, eq).trim()] = ln.slice(eq + 1).trim();
			}
			return out;
		}

		function mapMetaErrorText(code) {
			if (!code) return "未知错误";
			if (code === "ERR:INVALID_NAME_CHAR") return "设备名称不能包含 < > \" ' \\ ; | 特殊字符";
			if (code === "ERR:NAME_TOO_LONG") return "设备名称超出 32 字节上限，请精简后再试";
			if (code === "ERR:NOT_ROUTER_MODE") return "当前路由器处于 AP/中继模式，无法修改主 DHCP 绑定";
			if (code === "ERR:INVALID_IP") return "请输入合法的局域网 IPv4 地址";
			if (code === "ERR:IP_OUT_OF_SUBNET") return "绑定 IP 不在路由器主网段内";
			if (code === "ERR:IP_IS_GATEWAY") return "不能使用网关地址、网络号或广播地址";
			if (code.indexOf("ERR:IP_CONFLICT:") === 0) return "该 IP 已被设备 " + code.slice(16) + " 静态绑定";
			return code;
		}

		function saveEditClientModal() {
			if (applyBusy) return;
			var target = getClientByMac(editTargetMac || selectedMac);
			if (!target) {
				closeEditClientModal();
				return;
			}

			var rawName = (E("ih_edit_name").value || "").trim();
			if (/[<>"'\\;|]/.test(rawName)) {
				showEditErr("设备名称不能包含 < > \" ' \\ ; | 等特殊字符");
				return;
			}
			if (utf8ByteLen(rawName) > 32) {
				showEditErr("设备名称超过 32 字节限制（当前 " + utf8ByteLen(rawName) + " 字节）");
				return;
			}

			var isRouterMode = (!lanInfo.swMode || lanInfo.swMode === "1");
			var wantBind = isRouterMode && E("ih_edit_dhcp_enable").checked;
			var wantIp = (E("ih_edit_dhcp_ip").value || "").trim();

			if (wantBind) {
				var ipErr = validateLanStaticIp(wantIp, target.mac);
				if (ipErr) {
					showEditErr(ipErr);
					return;
				}
			}

			var nameChanged = (rawName !== editOrigNameInput);
			var dhcpMode = "keep";
			if (isRouterMode) {
				if (wantBind && (!target.isStatic || wantIp !== target.staticIp || lanInfo.dhcpStaticX !== "1")) {
					dhcpMode = "bind";
				} else if (!wantBind && target.isStatic) {
					dhcpMode = "unbind";
				}
			}

			if (!nameChanged && dhcpMode === "keep") {
				closeEditClientModal();
				showToast("未修改设备名称或 DHCP 绑定配置。", "info");
				return;
			}

			var saveBtn = E("ih_edit_save_btn");
			saveBtn.disabled = true;
			applyBusy = true;
			showEditErr("");

			var reqId = makeReqId();
			var fields = {
				"iconhub_edit_name_set": nameChanged ? "1" : "0",
				"iconhub_edit_name_b64": nameChanged ? utf8ToB64(rawName) : "",
				"iconhub_edit_dhcp_mode": dhcpMode,
				"iconhub_edit_dhcp_ip": (dhcpMode === "bind") ? wantIp : ""
			};

			callApi(["prepare_client_meta", reqId, target.mac], fields, 10000, function(res) {
				if (res !== "OK") {
					applyBusy = false;
					saveBtn.disabled = false;
					showEditErr(mapMetaErrorText(res));
					return;
				}
				fetchTempText("iconhub_meta_" + reqId + ".txt", 8000, function(txt) {
					var meta = parseMetaLines(txt);
					var cChg = (meta.CUSTOM_CHANGED === "1");
					var dChg = (meta.DHCP_CHANGED === "1");
					if (!cChg && !dChg) {
						applyBusy = false;
						saveBtn.disabled = false;
						closeEditClientModal();
						showToast("配置与当前路由器一致，无需写入。", "info");
						return;
					}

					var payload = { "action_mode": "apply" };
					if (cChg) {
						var rawC = meta.CUSTOM_LIST_B64 || "";
						var decC = b64ToUtf8(rawC);
						if (rawC && !decC) {
							applyBusy = false;
							saveBtn.disabled = false;
							showEditErr("解码 custom_clientlist 失败，已中止写入以防覆盖原表");
							return;
						}
						payload["custom_clientlist"] = decC;
					}
					if (dChg) {
						var rawD = meta.DHCP_LIST_B64 || "";
						var decD = b64ToUtf8(rawD);
						if (rawD && !decD) {
							applyBusy = false;
							saveBtn.disabled = false;
							showEditErr("解码 dhcp_staticlist 失败，已中止写入以防覆盖原表");
							return;
						}
						payload["dhcp_staticlist"] = decD;
						if (meta.DHCP_STATIC_X === "1") payload["dhcp_static_x"] = "1";
						payload["rc_service"] = "restart_dnsmasq";
					}

					nativeApplyUserIcon(payload, function(res) {
						applyBusy = false;
						saveBtn.disabled = false;
						if (res && String(res.modify) === "0") {
							showEditErr("路由器固件拒绝写入 NVRAM（可能超出名称或静态 DHCP 列表长度上限）");
							return;
						}
						closeEditClientModal();
						if (dChg) {
							lanInfo.dhcpStaticX = meta.DHCP_STATIC_X || lanInfo.dhcpStaticX;
							showToast("已保存设备设置并平滑重载 dnsmasq（网络不中断）。", "ok");
							setTimeout(refreshClients, 600);
						} else {
							showToast("已更新设备名称。", "ok");
							refreshClients();
						}
					}, function(err) {
						applyBusy = false;
						saveBtn.disabled = false;
						showEditErr("写入路由器 NVRAM 失败: " + err);
					});
				}, function(err) {
					applyBusy = false;
					saveBtn.disabled = false;
					showEditErr("读取元数据响应失败: " + err);
				});
			}, function(err) {
				applyBusy = false;
				saveBtn.disabled = false;
				showEditErr("校验请求失败: " + err);
			});
		}

		function confirmUploadModal() {
			var mac = uploadTargetMac || selectedMac;
			if (!uploadImageEl || !mac || applyBusy) return;
			var targetSize = parseInt(E("ih_icon_size").value, 10) || 128;
			var fill = E("ih_up_fill_bg").checked;
			var scalePct = parseInt(E("ih_up_scale").value, 10) || 78;
			var uri = encodeImageElementToDataUri(uploadImageEl, targetSize, {
				fillBg: fill ? "#F3F3F5" : "",
				fillRatio: scalePct / 100
			});
			var label = uploadFileName || "本地图标";
			closeUploadModal();
			applyBusy = true;
			submitIconToRouter(mac, uri, label);
		}

		function nativeApplyUserIcon(payload, onSuccess, onError) {
			$.ajax({
				url: API_BASE + "/applyapp.cgi",
				dataType: "json",
				data: encodeURIComponent(JSON.stringify(payload)),
				type: "POST",
				timeout: (payload && payload.rc_service) ? 25000 : 12000,
				success: function(res) {
					if (typeof onSuccess === "function") onSuccess(res);
				},
				error: function(xhr, status) {
					if (typeof onError === "function") onError(status || "applyapp failed");
				}
			});
		}

		function submitIconToRouter(targetMac, dataUri, iconName, onDone) {
			if (dataUri.length > 65536) {
				applyBusy = false;
				showToast("图标导出体积过大 (" + dataUri.length + "B)，请将导出尺寸改为 96x96 或 64x64", "err");
				return;
			}
			nativeApplyUserIcon({
				"action_mode": "apply",
				"custom_usericon": targetMac + ">" + dataUri
			}, function() {
				for (var i = 0; i < clientsList.length; i++) {
					if (clientsList[i].mac === targetMac) {
						clientsList[i].hasIcon = true;
						clientsList[i].iconUri = dataUri;
						break;
					}
				}
				renderClients();
				var kb = (dataUri.length / 1024).toFixed(1);
				if (typeof onDone === "function") {
					onDone(kb);
				} else {
					applyBusy = false;
					showToast("已将「" + iconName + "」(" + kb + "KB) 应用到 " + formatMac(targetMac) + "，Web 与手机 App 将自动同步。", "ok");
				}
			}, function(err) {
				applyBusy = false;
				showToast("提交写入失败: " + err, "err");
			});
		}

		function deleteSelectedIcon() {
			var targetMac = selectedMac;
			if (!targetMac || applyBusy) return;
			if (!confirm("确认清除设备 " + formatMac(targetMac) + " 的自定义图标并恢复默认吗？")) return;
			applyBusy = true;
			// 提交 <MAC>>noupload 走 handle_upload_icon()，删除 .log 与 MD5 条目的同时强制刷新 usericon_update_time
			nativeApplyUserIcon({
				"action_mode": "apply",
				"custom_usericon": targetMac + ">noupload"
			}, function() {
				applyBusy = false;
				for (var i = 0; i < clientsList.length; i++) {
					if (clientsList[i].mac === targetMac) {
						clientsList[i].hasIcon = false;
						clientsList[i].iconUri = "";
						break;
					}
				}
				renderClients();
				showToast("已将 " + formatMac(targetMac) + " 恢复默认图标。", "ok");
			}, function(err) {
				applyBusy = false;
				showToast("清除请求失败: " + err, "err");
			});
		}

		function repairAppIconIndex() {
			if (applyBusy) return;
			var targets = [];
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].hasIcon) targets.push(clientsList[i]);
			}
			if (targets.length === 0) {
				showToast("当前没有已设置的自定义图标需要重建索引。", "info");
				return;
			}
			if (!confirm("确认重建全部 " + targets.length + " 个已设图标设备的 App 同步索引吗？（仅在手工拷图或恢复旧 JFFS 备份导致 App 不同步时使用）")) {
				return;
			}
			applyBusy = true;
			showToast("正在重置并重建 " + targets.length + " 个设备的 App 图标索引...", "info");
			callApi("reset_md5_index", {}, 6000, function() {
				var idx = 0;
				var okCount = 0;
				function stepNext() {
					if (idx >= targets.length) {
						applyBusy = false;
						showToast("已完成重建 " + okCount + "/" + targets.length + " 个设备的 App 索引，请在手机 App 下拉刷新设备列表。", "ok");
						return;
					}
					var item = targets[idx++];
					showToast("正在重建 App 索引 (" + idx + "/" + targets.length + "): " + item.name, "info");
					function pushNative(uri) {
						if (!uri || uri.indexOf("data:image/") !== 0) {
							stepNext();
							return;
						}
						nativeApplyUserIcon({
							"action_mode": "apply",
							"custom_usericon": item.mac + ">" + uri
						}, function() {
							okCount++;
							stepNext();
						}, function() {
							stepNext();
						});
					}
					if (item.iconUri && item.iconUri.indexOf("data:image/") === 0) {
						pushNative(item.iconUri);
					} else {
						var reqId = makeReqId();
						callApi(["get_client_icon", reqId, item.mac], {}, 5000, function(res) {
							if (res !== "OK") { stepNext(); return; }
							fetchTempText("iconhub_icon_" + reqId + ".txt", 5000, function(txt) {
								var uri = (txt || "").trim();
								if (uri.indexOf("data:image/") === 0) item.iconUri = uri;
								pushNative(uri);
							}, function() { stepNext(); });
						}, function() { stepNext(); });
					}
				}
				stepNext();
			}, function(err) {
				applyBusy = false;
				showToast("重置索引失败: " + err, "err");
			});
		}
	</script>
</head>
<body id="app" skin="ASUSWRT" onload="init();">
	<div id="TopBanner"></div>
	<div id="Loading" class="popup_bg"></div>
	<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
	<table class="content" align="center" cellpadding="0" cellspacing="0">
		<tr>
			<td width="17">&nbsp;</td>
			<td valign="top" width="202">
				<div id="mainMenu"></div>
				<div id="subMenu"></div>
			</td>
			<td valign="top">
				<div id="tabMenu" class="submenuBlock"></div>
				<table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
					<tr>
						<td align="left" valign="top">
							<table width="100%" border="0" cellpadding="5" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle" style="table-layout:fixed;">
								<tr>
									<td colspan="3" valign="top">
										<div class="ih_wrap">
											<!-- 现代 Flex 页头 -->
											<div class="ih_header">
												<div class="ih_title_group">
													<div class="ih_title">
														<span>IconHub 图标补完计划</span>
														<a class="ih_gh_ver" href="https://github.com/Rabbit-Spec/IconHub-ASUSGO/releases" target="_blank" rel="noopener noreferrer" title="GitHub Releases: Rabbit-Spec/IconHub-ASUSGO">
															<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.013 8.013 0 0016 8c0-4.42-3.58-8-8-8z"/></svg>
															<span id="ih_ver_badge">v0.1.1</span>
														</a>
													</div>
													<div class="ih_desc">
														写入华硕原生 <code>/jffs/usericon/</code>，设置后路由器「网络地图」与 ASUS Router 手机 App 自动同步。
													</div>
												</div>
												<button type="button" class="ih_btn" onclick="reload_Soft_Center();">返回软件中心</button>
											</div>

											<!-- 顶部加速源与状态栏 -->
											<div class="ih_bar">
												<span>加速源:</span>
												<select id="ih_mirror" class="ih_select" onchange="onMirrorSelectChange();">
													<option value="auto" selected="selected">自动选择</option>
													<option value="fastly">jsDelivr (Fastly)</option>
													<option value="gcore">jsDelivr (Gcore)</option>
													<option value="cdn">jsDelivr (默认)</option>
													<option value="ghfast">ghfast.top 反代</option>
													<option value="ghproxy">gh-proxy.com 反代</option>
													<option value="raw">GitHub Raw 直连</option>
													<option value="custom">自定义加速前缀</option>
												</select>
												<span id="ih_source_status" style="flex:1;min-width:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">初始化中...</span>
												<input type="button" class="ih_btn_mini" value="刷新图标库" onclick="loadIconIndex(true);" />
												<input type="button" class="ih_btn_mini" value="仓库设置" onclick="toggleSettings();" />
											</div>

											<!-- 可折叠现代配置卡片 -->
											<div id="ih_settings_box" class="ih_settings_card" style="display:none;">
												<div class="ih_settings_head">
													<span>图库源与导出配置</span>
													<span style="font-size:11px;font-weight:normal;color:var(--ih-text-muted);">实心底图自动转 JPEG 节省 JFFS 空间，透明图保留 PNG</span>
												</div>
												<div class="ih_settings_body">
													<div class="ih_field">
														<label>GitHub 仓库 / 分支</label>
														<div class="ih_field_row">
															<input type="text" id="ih_repo" class="ih_input" style="flex:1;min-width:140px;" placeholder="Rabbit-Spec/ASUS_Router_Icon" />
															<span>/</span>
															<input type="text" id="ih_branch" class="ih_input" style="width:76px;" placeholder="main" />
														</div>
													</div>
													<div class="ih_field">
														<label>写入图标尺寸</label>
														<div class="ih_field_row">
															<select id="ih_icon_size" class="ih_select" style="flex:1;">
																<option value="128">128 x 128（清晰，自动 JPG/PNG，推荐）</option>
																<option value="96">96 x 96（更省 JFFS 空间）</option>
																<option value="64">64 x 64（极小体积）</option>
															</select>
															<button type="button" class="ih_btn ih_btn_primary" onclick="saveConfigAndReload();">保存并刷新</button>
														</div>
													</div>
													<div class="ih_field ih_field_full">
														<label>自定义加速前缀</label>
														<input type="text" id="ih_custom_mirror" class="ih_input" style="width:100%;" placeholder="仅浏览器使用，支持 {url} 占位符。路由器中转使用 GitHub 原站" />
													</div>
													<div class="ih_field ih_field_full" style="border-top:1px solid var(--ih-border);padding-top:8px;margin-top:2px;">
														<div class="ih_field_row" style="justify-content:space-between;flex-wrap:wrap;gap:8px;">
															<span style="font-size:11px;color:var(--ih-text-muted);">应急维护：仅在手工拷图或恢复旧 JFFS 备份导致 App 图标不同步时使用</span>
															<input type="button" class="ih_btn_mini" value="修复App索引" title="重建已有图标的 App 同步索引" onclick="repairAppIconIndex();" />
														</div>
													</div>
												</div>
											</div>

											<!-- 主选图双栏区域 -->
											<div id="ih_workspace" class="ih_workspace">
												<!-- 左侧：路由器客户端列表 -->
												<div id="ih_panel_left" class="ih_panel_left">
													<div class="ih_panel_head">
														<div class="ih_panel_title">
															<span>路由器设备</span>
															<input type="button" class="ih_btn_mini" value="刷新" onclick="refreshClients();" />
														</div>
														<div class="ih_search_wrap">
															<input type="text" id="ih_client_search" class="ih_search" placeholder="搜索设备名 / IP / MAC..." oninput="onClientSearchInput();" />
															<span id="ih_client_search_clear" class="ih_search_clear" onclick="clearClientSearch();" title="清空">×</span>
														</div>
														<div id="ih_client_filters" class="ih_client_filters"></div>
													</div>
													<div id="ih_client_list" class="ih_client_list"></div>
													<div class="ih_selected_bar">
														<span id="ih_selected_info">正在读取...</span>
													</div>
												</div>

												<!-- 右侧：目标设备确认条 + 图标浏览与搜索 -->
												<div id="ih_panel_right" class="ih_panel_right">
													<div class="ih_panel_head">
														<div class="ih_target_bar">
															<div class="ih_target_left">
																<div id="ih_target_avatar" class="ih_target_avatar">无</div>
																<div id="ih_target_name" class="ih_target_text">请先在左侧选择一台设备</div>
															</div>
															<div class="ih_target_actions">
																<input type="button" id="ih_edit_btn_top" class="ih_btn_mini" style="display:none;" value="编辑设备" onclick="openEditClientModal();" />
																<input type="button" id="ih_del_btn_top" class="ih_btn_mini ih_btn_danger" style="display:none;" value="还原默认" onclick="deleteSelectedIcon();" />
																<input type="button" class="ih_btn_mini" value="上传本地图" onclick="triggerLocalUpload();" />
																<input type="button" id="ih_shape_btn" class="ih_btn_mini" value="预览: 圆角" onclick="togglePreviewShape();" />
																<span id="ih_match_count" style="font-size:11px;color:var(--ih-text-muted);white-space:nowrap;"></span>
															</div>
														</div>
														<div class="ih_search_wrap">
															<input type="text" id="ih_icon_search" class="ih_search" placeholder="搜索图标（中文、英文、全拼、首字母，如 stjqr / m30s）..." oninput="onIconSearchInput();" />
															<span id="ih_icon_search_clear" class="ih_search_clear" onclick="clearIconSearch();" title="清空">×</span>
														</div>
														<div class="ih_cats_wrap">
															<span class="ih_scroll_btn" onclick="scrollCats(-180);" title="向左滚动">‹</span>
															<div id="ih_cats" class="ih_cats" onwheel="onCatsWheel(event);"></div>
															<span class="ih_scroll_btn" onclick="scrollCats(180);" title="向右滚动">›</span>
														</div>
														<div id="ih_subcats_panel" class="ih_subcats_panel" style="display:none;">
															<div class="ih_subcats_head">
																<span id="ih_subcats_title">选择厂商</span>
																<input type="button" id="ih_subcats_toggle" class="ih_btn_mini" value="展开全部" onclick="toggleSubcatsExpand();" />
															</div>
															<div id="ih_subcats" class="ih_subcats"></div>
														</div>
														<div id="ih_rec_bar" class="ih_rec_bar"></div>
													</div>
													<div id="ih_icon_grid" class="ih_icon_grid" onscroll="onIconGridScroll();"></div>
												</div>
											</div>
											<div id="ih_toast" class="ih_toast" onclick="hideToast();" title="点击关闭"></div>
											<input type="file" id="ih_local_file" accept="image/*" style="display:none;" onchange="onLocalFileChange(this);" />
											<div id="ih_upload_modal" class="ih_modal_mask" onmousedown="this._maskDown=(event.target===this);" onclick="var ok=this._maskDown;this._maskDown=false;if(ok&&event.target===this&&!applyBusy)closeUploadModal();">
												<div class="ih_modal">
													<div class="ih_modal_head">
														<span>本地图标裁切并应用</span>
														<input type="button" class="ih_btn_mini" value="关闭" onclick="closeUploadModal();" />
													</div>
													<div class="ih_modal_body">
														<div id="ih_up_preview_box" class="ih_upload_preview_box">
															<canvas id="ih_up_canvas" width="128" height="128"></canvas>
														</div>
														<div class="ih_modal_opt">
															<span style="color:var(--ih-text-muted);">目标设备:</span>
															<b id="ih_up_target_label" style="overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"></b>
														</div>
														<div class="ih_modal_opt">
															<label style="display:flex;align-items:center;gap:6px;cursor:pointer;">
																<input type="checkbox" id="ih_up_fill_bg" checked="checked" onchange="updateUploadPreview();" />
																<span>填充华硕浅灰底 (#F3F3F5) 适配 App 居中</span>
															</label>
														</div>
														<div class="ih_modal_opt">
															<span>缩放比例:</span>
															<input type="range" id="ih_up_scale" min="60" max="100" value="78" style="flex:1;" oninput="updateUploadPreview();" />
															<span id="ih_up_scale_val" style="width:36px;text-align:right;">78%</span>
														</div>
													</div>
													<div class="ih_modal_foot">
														<button type="button" class="ih_btn" onclick="closeUploadModal();">取消</button>
														<button type="button" class="ih_btn ih_btn_primary" onclick="confirmUploadModal();">写入路由器</button>
													</div>
												</div>
											</div>
											<div id="ih_edit_modal" class="ih_modal_mask" onmousedown="this._maskDown=(event.target===this);" onclick="var ok=this._maskDown;this._maskDown=false;if(ok&&event.target===this&&!applyBusy)closeEditClientModal();">
												<div class="ih_modal">
													<div class="ih_modal_head">
														<span>编辑设备名称与 DHCP 绑定</span>
														<input type="button" class="ih_btn_mini" value="关闭" onclick="closeEditClientModal();" />
													</div>
													<div class="ih_modal_body">
														<div id="ih_edit_meta" class="ih_edit_meta"></div>
														<div class="ih_edit_group">
															<div class="ih_edit_label_row">
																<label for="ih_edit_name">设备名称</label>
																<span id="ih_edit_name_cnt">0 / 32 字节</span>
															</div>
															<input type="text" id="ih_edit_name" class="ih_input" style="width:100%;" placeholder="留空则清除自定义名称并恢复主机名，禁用 &lt; &gt; &quot; '" oninput="onEditNameInput();" />
														</div>
														<div class="ih_edit_group">
															<div class="ih_modal_opt" style="margin-bottom:6px;">
																<label style="display:flex;align-items:center;gap:6px;cursor:pointer;font-weight:600;">
																	<input type="checkbox" id="ih_edit_dhcp_enable" onchange="onEditDhcpToggle();" />
																	<span>启用 DHCP 静态 IP 绑定</span>
																</label>
															</div>
															<input type="text" id="ih_edit_dhcp_ip" class="ih_input" style="width:100%;" placeholder="例如 192.168.50.28" oninput="showEditErr('');" />
															<div id="ih_edit_dhcp_hint" class="ih_edit_hint"></div>
														</div>
														<div id="ih_edit_err" class="ih_edit_err"></div>
													</div>
													<div class="ih_modal_foot">
														<button type="button" class="ih_btn" onclick="closeEditClientModal();">取消</button>
														<button type="button" id="ih_edit_save_btn" class="ih_btn ih_btn_primary" onclick="saveEditClientModal();">保存设置</button>
													</div>
												</div>
											</div>
											<div id="ih_apply_modal" class="ih_modal_mask" onmousedown="this._maskDown=(event.target===this);" onclick="var ok=this._maskDown;this._maskDown=false;if(ok&&event.target===this&&!applyBusy)closeApplyIconModal();">
												<div class="ih_modal">
													<div class="ih_modal_head">
														<span>应用设备图标</span>
														<input type="button" class="ih_btn_mini" value="关闭" onclick="closeApplyIconModal();" />
													</div>
													<div class="ih_modal_body">
														<div class="ih_apply_preview_row">
															<div id="ih_apply_preview_box" class="ih_apply_preview_box">
																<img id="ih_apply_preview_img" src="" alt="" onerror="onThumbError(this);" />
															</div>
															<div class="ih_apply_target_info">
																<div style="font-weight:600;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;" id="ih_apply_target_name"></div>
																<div class="ih_apply_sub" id="ih_apply_target_meta"></div>
															</div>
														</div>
														<div class="ih_edit_group" style="margin-bottom:4px;">
															<div class="ih_edit_label_row">
																<label for="ih_apply_name">同步修改设备名称</label>
																<span id="ih_apply_name_cnt">0 / 32 字节</span>
															</div>
															<input type="text" id="ih_apply_name" class="ih_input" style="width:100%;" placeholder="输入应用后的设备名称（不超过 32 字节）" oninput="onApplyNameInput();" onkeydown="if(event&&event.key==='Enter'){event.preventDefault();confirmApplyCatalogIcon(true);}" />
															<div class="ih_edit_hint">华硕固件限制自定义名称上限 32 字节；超长时可手动精简后再点「应用图标并改名」。</div>
														</div>
														<div id="ih_apply_err" class="ih_edit_err"></div>
													</div>
													<div class="ih_modal_foot">
														<button type="button" class="ih_btn" onclick="closeApplyIconModal();">取消</button>
														<button type="button" class="ih_btn" onclick="confirmApplyCatalogIcon(false);">仅应用图标</button>
														<button type="button" class="ih_btn ih_btn_primary" onclick="confirmApplyCatalogIcon(true);">应用图标并改名</button>
													</div>
												</div>
											</div>
										</div>
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</td>
			<td width="10" align="center" valign="top"></td>
		</tr>
	</table>
	<div id="footer"></div>
</body>
</html>
