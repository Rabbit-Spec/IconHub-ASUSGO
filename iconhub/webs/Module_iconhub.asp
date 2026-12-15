<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<meta http-equiv="Pragma" content="no-cache">
	<meta http-equiv="Expires" content="-1">
	<link rel="shortcut icon" href="/images/favicon.png">
	<link rel="icon" href="/images/favicon.png">
	<title>图标补完计划</title>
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
		.ih_wrap {
			--ih-accent: #0ea5e9;
			--ih-accent-strong: #2563eb;
			--ih-accent-border: #38bdf8;
			--ih-accent-glow: rgba(14,165,233,0.28);
			--ih-bg-card: #161c24;
			--ih-bg-head: #1d2530;
			--ih-bg-sub: #131922;
			--ih-bg-input: #11161d;
			--ih-bg-hover: #212b38;
			--ih-bg-chip: #1b2430;
			--ih-border: rgba(255,255,255,0.09);
			--ih-border-strong: #334155;
			--ih-text: #e6edf5;
			--ih-text-strong: #f8fafc;
			--ih-text-muted: #94a3b8;
			--ih-btn-bg: rgba(255,255,255,0.08);
			--ih-btn-border: rgba(255,255,255,0.20);
			--ih-btn-hover: rgba(255,255,255,0.16);
			width: 100%; max-width: 960px; margin: 0 auto;
			padding: 10px 10px 14px; box-sizing: border-box;
			color: var(--ih-text);
		}
		.ih_wrap.ih_light {
			--ih-bg-card: #ffffff;
			--ih-bg-head: #f1f5f9;
			--ih-bg-sub: #f8fafc;
			--ih-bg-input: #ffffff;
			--ih-bg-hover: #e2e8f0;
			--ih-bg-chip: #f1f5f9;
			--ih-border: rgba(15,23,42,0.14);
			--ih-border-strong: rgba(15,23,42,0.22);
			--ih-text: #1e293b;
			--ih-text-strong: #0f172a;
			--ih-text-muted: #64748b;
			--ih-btn-bg: rgba(15,23,42,0.06);
			--ih-btn-border: rgba(15,23,42,0.20);
			--ih-btn-hover: rgba(15,23,42,0.12);
		}
		#app[skin=ROG] .ih_wrap {
			--ih-accent: #cf2a36;
			--ih-accent-strong: #9e1b24;
			--ih-accent-border: #ef4444;
			--ih-accent-glow: rgba(207,42,54,0.28);
		}
		#app[skin=TS] .ih_wrap,
		#app[skin=TX] .ih_wrap {
			--ih-accent: #158f80;
			--ih-accent-strong: #0d9488;
			--ih-accent-border: #2ed9c3;
			--ih-accent-glow: rgba(46,217,195,0.25);
		}
		#app[skin=TUF] .ih_wrap {
			--ih-accent: #d0982c;
			--ih-accent-strong: #a87616;
			--ih-accent-border: #eab308;
			--ih-accent-glow: rgba(208,152,44,0.28);
		}

		/* 现代页头，对齐系统级插件风格 */
		.ih_header {
			display: flex; align-items: center; justify-content: space-between;
			gap: 12px; padding-bottom: 10px;
			border-bottom: 1px solid var(--ih-border);
		}
		.ih_title_group { min-width: 0; }
		.ih_title {
			display: flex; align-items: center; gap: 8px;
			font-size: 16px; font-weight: 700; color: var(--ih-text-strong);
		}
		.ih_ver {
			display: inline-block; font-size: 11px; font-weight: 600;
			padding: 1px 7px; border-radius: 999px;
			background: var(--ih-btn-bg); border: 1px solid var(--ih-border-strong);
			color: var(--ih-text-muted);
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
			line-height: 1 !important; border-radius: 5px !important;
			border: 1px solid var(--ih-btn-border) !important;
			background: var(--ih-btn-bg) !important; color: var(--ih-text) !important;
			cursor: pointer !important; white-space: nowrap; box-sizing: border-box !important;
			transition: background 0.15s, border-color 0.15s;
		}
		.ih_btn:hover { background: var(--ih-btn-hover) !important; border-color: var(--ih-accent-border) !important; }
		.ih_btn_primary {
			background: var(--ih-accent) !important; border-color: var(--ih-accent-border) !important;
			color: #fff !important; font-weight: 600;
		}
		.ih_btn_primary:hover { background: var(--ih-accent-strong) !important; color: #fff !important; }
		.ih_btn_mini {
			display: inline-flex; align-items: center; justify-content: center;
			padding: 3px 9px; font-size: 11px; line-height: 1.3; cursor: pointer;
			background: var(--ih-btn-bg); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); border-radius: 5px;
			white-space: nowrap; transition: all 0.15s;
		}
		.ih_btn_mini:hover { border-color: var(--ih-accent-border); background: var(--ih-btn-hover); }
		.ih_btn_danger { border-color: rgba(239,68,68,0.45); color: #f87171; }
		.ih_btn_danger:hover { background: rgba(220,38,38,0.18); border-color: #ef4444; }
		.ih_wrap.ih_light .ih_btn_danger { color: #dc2626; }

		.ih_bar {
			display: flex; align-items: center; flex-wrap: wrap; gap: 8px;
			padding: 9px 12px; background: var(--ih-bg-card); border: 1px solid var(--ih-border);
			border-radius: 8px; color: var(--ih-text); font-size: 12px; margin-top: 10px;
			width: 100%; box-sizing: border-box;
		}
		.ih_select, .ih_input {
			height: 28px; box-sizing: border-box; padding: 0 8px;
			background: var(--ih-bg-input); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); border-radius: 5px;
			font-size: 12px; outline: none;
		}
		.ih_select:focus, .ih_input:focus { border-color: var(--ih-accent-border); }

		.ih_status_ok { color: #10b981; font-weight: 600; }
		.ih_status_warn { color: #f59e0b; font-weight: 600; }
		.ih_status_err { color: #ef4444; font-weight: 600; }

		/* 现代折叠设置卡片（替代旧式 FormTable） */
		.ih_settings_card {
			margin-top: 8px; background: var(--ih-bg-card); border: 1px solid var(--ih-border);
			border-radius: 8px; overflow: hidden; font-size: 12px;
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
		.ih_field { display: flex; flex-direction: column; gap: 4px; }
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
			background: var(--ih-bg-card); border: 1px solid var(--ih-border); border-radius: 8px;
			display: flex; flex-direction: column;
			height: calc(100vh - 180px); min-height: 480px; overflow: hidden;
		}
		.ih_panel_right {
			flex: 1 1 0; width: 0; min-width: 0; box-sizing: border-box;
			background: var(--ih-bg-card); border: 1px solid var(--ih-border); border-radius: 8px;
			display: flex; flex-direction: column;
			height: calc(100vh - 180px); min-height: 480px; overflow: hidden;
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
			border: 1px solid var(--ih-border-strong); border-radius: 6px;
			font-size: 12px; outline: none; transition: border-color 0.15s;
		}
		.ih_search:focus { border-color: var(--ih-accent-border); }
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
			border-radius: 5px; cursor: pointer; user-select: none;
			background: var(--ih-bg-input); color: var(--ih-text-muted);
			border: 1px solid var(--ih-border); transition: all 0.15s;
			white-space: nowrap;
		}
		.ih_cfilter:hover { border-color: var(--ih-accent-border); color: var(--ih-text-strong); }
		.ih_cfilter.active {
			background: var(--ih-accent); border-color: var(--ih-accent-border);
			color: #fff; font-weight: 600;
		}

		.ih_client_list { flex: 1; overflow-y: auto; padding: 8px; }
		.ih_client_item {
			display: flex; align-items: center; gap: 9px; padding: 7px 8px;
			border-radius: 7px; cursor: pointer; border: 1px solid transparent;
			border-left: 3px solid transparent; margin-bottom: 4px;
			transition: background 0.15s, border-color 0.15s;
		}
		.ih_client_item:hover { background: var(--ih-bg-hover); }
		.ih_client_item.active {
			background: linear-gradient(90deg, var(--ih-accent-glow), transparent);
			border-color: var(--ih-accent-border); border-left-color: var(--ih-accent);
		}
		.ih_client_thumb {
			width: 40px; height: 40px; border-radius: 50%; flex-shrink: 0;
			background: var(--ih-bg-input); border: 1px solid var(--ih-border-strong);
			display: flex; align-items: center; justify-content: center;
			overflow: hidden; color: var(--ih-text-muted); font-size: 11px;
		}
		.ih_client_thumb.has-img { background: #f3f3f5; border-color: rgba(148,163,184,0.35); }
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
		.ih_dot_on { background: #10b981; box-shadow: 0 0 5px rgba(16,185,129,0.55); }
		.ih_dot_off { background: #64748b; }
		.ih_selected_bar {
			padding: 7px 10px; border-top: 1px solid var(--ih-border);
			background: var(--ih-bg-head); color: var(--ih-text-muted); font-size: 11px;
			display: flex; justify-content: space-between; align-items: center; gap: 6px;
		}

		/* 右侧吸顶目标设备防误触栏 */
		.ih_target_bar {
			display: flex; align-items: center; justify-content: space-between; gap: 8px;
			padding: 6px 9px; margin-bottom: 8px; border-radius: 6px;
			background: var(--ih-bg-sub); border: 1px solid var(--ih-border);
		}
		.ih_target_left {
			display: flex; align-items: center; gap: 8px; min-width: 0; flex: 1;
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
			display: flex; align-items: center; gap: 5px; flex-shrink: 0;
		}

		/* 一级横向胶囊分类栏 */
		.ih_cats_wrap {
			display: flex; align-items: center; gap: 4px; margin-top: 8px;
			width: 100%; overflow: hidden; box-sizing: border-box;
		}
		.ih_scroll_btn {
			width: 22px; height: 24px; line-height: 22px; text-align: center;
			background: var(--ih-bg-input); color: var(--ih-text-muted);
			border: 1px solid var(--ih-border-strong); border-radius: 5px;
			cursor: pointer; flex-shrink: 0; font-size: 14px; user-select: none;
		}
		.ih_scroll_btn:hover { border-color: var(--ih-accent-border); color: var(--ih-text-strong); }
		.ih_cats {
			width: 0; flex: 1 1 0; min-width: 0; display: flex; flex-wrap: nowrap; align-items: center;
			gap: 6px; overflow-x: auto; white-space: nowrap; scrollbar-width: none; padding: 2px 0;
		}
		.ih_cats::-webkit-scrollbar { display: none; }
		.ih_cat_tab {
			display: inline-flex; align-items: center; gap: 4px; flex-shrink: 0;
			padding: 4px 10px; font-size: 11px; border-radius: 999px; cursor: pointer;
			background: var(--ih-bg-input); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); user-select: none; transition: all 0.15s;
		}
		.ih_cat_tab:hover { border-color: var(--ih-accent-border); }
		.ih_cat_tab.active {
			background: linear-gradient(135deg, var(--ih-accent-strong), var(--ih-accent));
			border-color: var(--ih-accent-border); color: #fff; font-weight: 600;
			box-shadow: 0 2px 8px var(--ih-accent-glow);
		}
		.ih_cat_tab .ih_cnt {
			font-size: 10px; opacity: 0.82; background: rgba(0,0,0,0.22);
			padding: 0 5px; border-radius: 999px;
		}
		.ih_wrap.ih_light .ih_cat_tab:not(.active) .ih_cnt { background: rgba(15,23,42,0.08); }

		/* 二级厂商筛选独立底板 */
		.ih_subcats_panel {
			margin-top: 8px; padding: 7px 8px; background: var(--ih-bg-sub);
			border: 1px solid rgba(16,185,129,0.28); border-radius: 6px;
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
			padding: 3px 8px; font-size: 11px; border-radius: 5px; cursor: pointer;
			background: var(--ih-bg-chip); color: var(--ih-text);
			border: 1px solid var(--ih-border-strong); user-select: none; transition: all 0.15s;
		}
		.ih_subcat_tab:hover { border-color: #10b981; }
		.ih_subcat_tab.active {
			background: linear-gradient(135deg, #059669, #10b981);
			border-color: #34d399; color: #fff; font-weight: 600;
		}

		/* 智能匹配推荐条 */
		.ih_rec_bar {
			margin-top: 8px; padding: 6px 8px; border-radius: 6px;
			background: var(--ih-bg-sub); border: 1px dashed var(--ih-accent-border);
			display: none; align-items: center; gap: 6px; flex-wrap: wrap;
		}
		.ih_rec_label { font-size: 11px; color: var(--ih-accent-border); font-weight: 600; white-space: nowrap; }
		.ih_wrap.ih_light .ih_rec_label { color: var(--ih-accent-strong); }
		.ih_rec_chip {
			display: inline-flex; align-items: center; gap: 5px;
			padding: 2px 7px 2px 3px; border-radius: 999px; cursor: pointer;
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
			background: var(--ih-bg-head); border: 1px solid var(--ih-border); border-radius: 8px;
			padding: 9px 6px 7px; text-align: center; cursor: pointer;
			transition: border-color 0.15s, transform 0.12s, background 0.15s, box-shadow 0.15s;
		}
		.ih_icon_card:hover {
			border-color: var(--ih-accent-border); background: var(--ih-bg-hover); transform: translateY(-2px);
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
			max-width: 390px; padding: 10px 14px; border-radius: 8px; font-size: 12px;
			line-height: 1.45; background: #1e293b; border: 1px solid #38bdf8;
			color: #f8fafc; box-shadow: 0 10px 28px rgba(0,0,0,0.45);
			display: none; cursor: pointer;
		}

		/* 本地图片直传裁切弹窗 */
		.ih_modal_mask {
			position: fixed; left: 0; top: 0; right: 0; bottom: 0;
			background: rgba(0,0,0,0.65); z-index: 9998;
			display: none; align-items: center; justify-content: center; padding: 16px;
		}
		.ih_modal {
			width: 100%; max-width: 380px; border-radius: 10px;
			background: var(--ih-bg-card); border: 1px solid var(--ih-border-strong);
			color: var(--ih-text); box-shadow: 0 18px 40px rgba(0,0,0,0.5); overflow: hidden;
		}
		.ih_modal_head {
			padding: 10px 14px; background: var(--ih-bg-head);
			border-bottom: 1px solid var(--ih-border);
			display: flex; justify-content: space-between; align-items: center;
			font-weight: 600; font-size: 13px; color: var(--ih-text-strong);
		}
		.ih_modal_body { padding: 14px; font-size: 12px; }
		.ih_upload_preview_box {
			width: 128px; height: 128px; margin: 0 auto 12px;
			border-radius: 22px; overflow: hidden;
			border: 1px solid var(--ih-border-strong);
			background: repeating-conic-gradient(#cbd5e1 0% 25%, #e2e8f0 0% 50%) 50% / 16px 16px;
		}
		.ih_upload_preview_box.round { border-radius: 50%; }
		.ih_upload_preview_box canvas { width: 128px; height: 128px; display: block; }
		.ih_modal_opt { margin-bottom: 10px; display: flex; align-items: center; gap: 8px; }
		.ih_modal_foot {
			padding: 10px 14px; border-top: 1px solid var(--ih-border);
			display: flex; justify-content: flex-end; gap: 8px;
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
		var clientsList = [];
		var selectedMac = "";
		var clientFilterMode = "all";
		var iconIndex = null;
		var activeGroup = "ALL";
		var activeCat = "ALL";
		var groupCatMap = {};
		var filteredIcons = [];
		var renderedCount = 0;
		var ICON_PAGE_SIZE = 80;
		var subcatsExpanded = false;
		var previewRound = false;
		var activeMirrorKey = "";
		var customMirrorVal = "";
		var applyBusy = false;
		var searchTimer = null;
		var toastTimer = null;
		var uploadImageEl = null;
		var uploadFileName = "";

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
			macmini: ["mac", "迷你主机", "苹果"],
			macstudio: ["mac", "studio", "苹果"],
			appletv: ["apple", "tv", "电视盒"],
			homepod: ["homepod", "音箱", "苹果"],
			roborock: ["roborock", "石头", "扫地", "扫拖"],
			dreame: ["dreame", "追觅", "扫地", "扫拖"],
			aqara: ["aqara", "绿米", "网关", "开关"],
			lumi: ["aqara", "绿米", "小米"],
			yeelight: ["yeelight", "易来", "灯"],
			yeelink: ["yeelight", "易来", "灯"],
			xiaomi: ["xiaomi", "米家", "小米"],
			mijia: ["米家", "小米"],
			zhimi: ["智米", "空气净化", "风扇"],
			chunmi: ["米家", "电饭煲", "电磁炉"],
			midjd: ["米家", "冰箱", "洗衣机"],
			mibx: ["米家", "洗衣机", "冰箱"],
			yunmi: ["云米", "viomi"],
			viomi: ["云米"],
			philips: ["philips", "飞利浦", "灯"],
			synology: ["synology", "群晖", "nas"],
			diskstation: ["synology", "群晖", "nas"],
			qnap: ["qnap", "威联通", "nas"],
			playstation: ["ps5", "ps4", "索尼", "游戏机"],
			ps5: ["ps5", "索尼", "游戏机"],
			nintendo: ["switch", "任天堂", "游戏机"],
			switch: ["switch", "任天堂", "游戏机"],
			huawei: ["huawei", "华为", "荣耀"],
			honor: ["honor", "荣耀", "华为"],
			oppo: ["oppo"],
			vivo: ["vivo"],
			oneplus: ["一加", "oneplus"],
			asus: ["asus", "华硕", "路由器"],
			rog: ["rog", "玩家国度", "华硕"]
		};

		var FALLBACK_SVG_URI = "data:image/svg+xml;charset=utf-8," + encodeURIComponent(
			"<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'>" +
			"<rect width='64' height='64' rx='12' fill='#e2e8f0'/>" +
			"<circle cx='32' cy='26' r='8' fill='#94a3b8'/>" +
			"<path d='M16 48c3-8 29-8 32 0' fill='#94a3b8'/></svg>"
		);

		function menu_hook(title, tab) {
			tabtitle[tabtitle.length - 1] = new Array("", "图标补完计划");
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
			el.style.borderColor = (level === "err") ? "#ef4444" : ((level === "ok") ? "#10b981" : "#38bdf8");
			el.innerHTML = escapeHtml(msg);
			var ttl = (level === "err") ? 6000 : 3800;
			toastTimer = setTimeout(function() { el.style.display = "none"; }, ttl);
		}

		function callApi(action, fields, timeoutMs, onSuccess, onError) {
			var id = parseInt(Math.random() * 100000000, 10);
			var postData = { "id": id, "method": "iconhub_api.sh", "params": [action], "fields": fields || {} };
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

		// 兼容 UI4 自动撑高 iframe 与 UI3 独立页面，动态撑满底部可视区域消除留白
		function syncWorkspaceHeight() {
			var ws = E("ih_workspace");
			var left = E("ih_panel_left");
			var right = E("ih_panel_right");
			if (!ws || !left || !right) return;
			if ((window.innerWidth || document.documentElement.clientWidth || 960) <= 760) {
				left.style.height = "";
				right.style.height = "";
				return;
			}
			var scrollY = window.pageYOffset || document.documentElement.scrollTop || 0;
			var wsDocTop = Math.max(0, ws.getBoundingClientRect().top + scrollY);
			var availH = window.innerHeight || document.documentElement.clientHeight || 800;
			var inFrame = false;
			try {
				if (window.frameElement && window.parent && window.parent !== window) {
					inFrame = true;
					var pWin = window.parent;
					var pVh = pWin.innerHeight || (pWin.document && pWin.document.documentElement.clientHeight) || 0;
					if (pVh > 240) {
						var fRect = window.frameElement.getBoundingClientRect();
						var pScrollY = pWin.pageYOffset || (pWin.document && pWin.document.documentElement.scrollTop) || 0;
						var fDocTop = Math.max(0, fRect.top + pScrollY);
						if (fDocTop < pVh - 240) {
							availH = pVh - fDocTop - 6;
						}
					}
				}
			} catch (e) {}

			var footer = E("footer");
			var footerH = (!inFrame && footer && footer.offsetHeight > 0) ? footer.offsetHeight : 0;
			var h = Math.max(480, Math.floor(availH - wsDocTop - footerH - 16));
			left.style.height = h + "px";
			right.style.height = h + "px";
		}

		function init() {
			show_menu(menu_hook);
			set_skin();
			syncWorkspaceHeight();
			setTimeout(syncWorkspaceHeight, 80);
			setTimeout(syncWorkspaceHeight, 300);
			if (window.addEventListener) {
				window.addEventListener("resize", syncWorkspaceHeight);
				try {
					if (window.parent && window.parent !== window && window.parent.addEventListener) {
						window.parent.addEventListener("resize", syncWorkspaceHeight);
						window.addEventListener("unload", function() {
							try { window.parent.removeEventListener("resize", syncWorkspaceHeight); } catch (e) {}
						});
					}
				} catch (e) {}
			}
			loadConfig(function() {
				refreshClients();
				loadIconIndex(false);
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
			if (E("ih_mirror").value === "custom") {
				E("ih_settings_box").style.display = "block";
				syncWorkspaceHeight();
			}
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

		function getIndexCacheKey() {
			var rb = getRepoBranch();
			var mode = E("ih_mirror").value || "auto";
			var custom = E("ih_custom_mirror").value.trim();
			return INDEX_CACHE_PREFIX + rb.repo + "@" + rb.branch + "|" + mode + "|" + custom;
		}

		function setSourceStatus(html) {
			E("ih_source_status").innerHTML = html;
		}

		function loadIconIndex(forceRefresh) {
			var cacheKey = getIndexCacheKey();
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
								activeMirrorKey = parsed.mirrorKey || "fastly";
								onIndexLoaded(parsed.data, parsed.sourceKey || activeMirrorKey, true);
								return;
							}
						}
					}
				} catch (e) {}
			}

			var candidates = getCandidateMirrors();
			setSourceStatus("<span class='ih_status_warn'>正在探测可用源...</span>");
			E("ih_icon_grid").innerHTML = "<div class='ih_empty'>正在加载图标索引 (dist/icons.json)...</div>";

			var idx = 0;
			function tryNext() {
				if (idx >= candidates.length) {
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
				if (forceRefresh) url += (url.indexOf("?") === -1 ? "?" : "&") + "_t=" + Date.now();
				setSourceStatus("<span class='ih_status_warn'>正在尝试: " + escapeHtml(MIRROR_LABELS[mKey] || mKey) + "...</span>");
				$.ajax({
					type: "GET",
					url: url,
					dataType: "json",
					cache: !forceRefresh,
					timeout: 5000,
					success: function(data) {
						if (data && Array.isArray(data.icons)) {
							activeMirrorKey = mKey;
							try {
								if (window.sessionStorage) {
									window.sessionStorage.setItem(cacheKey, JSON.stringify({
										ts: Date.now(), mirrorKey: mKey, sourceKey: mKey, data: data
									}));
								}
							} catch (e) {}
							onIndexLoaded(data, mKey, false);
						} else {
							tryNext();
						}
					},
					error: function() {
						tryNext();
					}
				});
			}
			tryNext();
		}

		function loadIndexViaRouter() {
			var candidates = getCandidateMirrors();
			var tryUrl = buildAssetUrl(candidates[0] || "raw", "dist/icons.json");
			var reqId = makeReqId();
			setSourceStatus("<span class='ih_status_warn'>路由器正在拉取索引...</span>");
			callApi("proxy_fetch", { "iconhub_proxy_url": tryUrl, "iconhub_req_id": reqId }, 18000, function(res) {
				if (res !== "OK") {
					setSourceStatus("<span class='ih_status_err'>中转拉取失败: " + escapeHtml(res || "未知错误") + "</span>");
					return;
				}
				fetchTempText("iconhub_proxy_" + reqId + ".txt", 8000, function(b64) {
					try {
						var txt = b64ToUtf8(b64.trim());
						var data = JSON.parse(txt);
						if (data && Array.isArray(data.icons)) {
							activeMirrorKey = candidates[0] || "raw";
							onIndexLoaded(data, "router", false);
							return;
						}
					} catch (e) {}
					setSourceStatus("<span class='ih_status_err'>中转索引解析失败</span>");
				}, function(err) {
					setSourceStatus("<span class='ih_status_err'>读取中转结果失败: " + escapeHtml(err) + "</span>");
				});
			}, function(err) {
				setSourceStatus("<span class='ih_status_err'>中转请求失败: " + escapeHtml(err) + "</span>");
			});
		}

		function onIndexLoaded(data, sourceKey, fromCache) {
			iconIndex = data;
			activeGroup = "ALL";
			activeCat = "ALL";
			var ver = data.version ? (" v" + data.version) : "";
			var cacheTag = fromCache ? " · 已缓存" : "";
			setSourceStatus(
				"<span class='ih_status_ok'>已连接: " + escapeHtml(MIRROR_LABELS[sourceKey] || sourceKey) +
				"</span> &nbsp;|&nbsp; 共 <b>" + data.icons.length + "</b> 个图标" + escapeHtml(ver + cacheTag)
			);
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
			groupCatMap = {};
			var topItems = [];
			var seenGroup = {};

			for (var i = 0; i < cats.length; i++) {
				var c = cats[i];
				var grp = c.group || "";
				if (grp) {
					if (!groupCatMap[grp]) groupCatMap[grp] = {};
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
			var html = "<span class='ih_cat_tab " + (isAllTop ? "active" : "") + "' onclick='selectTop(\"ALL\", false);'>全部 <span class='ih_cnt'>" + iconIndex.icons.length + "</span></span>";
			for (var j = 0; j < topItems.length; j++) {
				var item = topItems[j];
				var act = item.isGroup ? (activeGroup === item.id) : (activeGroup === "ALL" && activeCat === item.id);
				var arrow = item.isGroup ? " ▾" : "";
				html += "<span class='ih_cat_tab" + (act ? " active" : "") + "' onclick='selectTop(" + JSON.stringify(item.id) + ", " + (item.isGroup ? "true" : "false") + ");'>" +
					escapeHtml(item.label) + arrow + " <span class='ih_cnt'>" + item.count + "</span></span>";
			}
			box.innerHTML = html;

			if (activeGroup !== "ALL" && seenGroup[activeGroup]) {
				var grpObj = seenGroup[activeGroup];
				E("ih_subcats_title").innerHTML = "选择 <b>" + escapeHtml(grpObj.label) + "</b> 厂商（共 " + grpObj.children.length + " 个）";
				E("ih_subcats_toggle").value = subcatsExpanded ? "收起厂商" : ("展开全部 " + grpObj.children.length + " 个");
				subBox.className = "ih_subcats" + (subcatsExpanded ? " expanded" : "");
				var subHtml = "<span class='ih_subcat_tab" + (activeCat === "ALL" ? " active" : "") + "' onclick='selectSubCat(\"ALL\");'>全部 <span class='ih_cnt'>" + grpObj.count + "</span></span>";
				for (var k = 0; k < grpObj.children.length; k++) {
					var sc = grpObj.children[k];
					var sAct = (activeCat === sc.id) ? " active" : "";
					subHtml += "<span class='ih_subcat_tab" + sAct + "' onclick='selectSubCat(" + JSON.stringify(sc.id) + ");'>" +
						escapeHtml(sc.zh || sc.id) + " <span class='ih_cnt'>" + sc.count + "</span></span>";
				}
				subBox.innerHTML = subHtml;
				subPanel.style.display = "block";
			} else {
				subBox.innerHTML = "";
				subPanel.style.display = "none";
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
			renderIcons();
		}

		function selectSubCat(catId) {
			activeCat = catId;
			renderCategories();
			renderIcons();
		}

		function renderIcons() {
			var grid = E("ih_icon_grid");
			if (!iconIndex || !Array.isArray(iconIndex.icons)) return;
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
			var tried = parseInt(imgEl.getAttribute("data-retry") || "0", 10);
			var rel = imgEl.getAttribute("data-rel") || "";
			var fallbacks = ["fastly", "gcore", "cdn", "raw"];
			var curMirror = imgEl.getAttribute("data-mirror") || activeMirrorKey || "fastly";
			while (tried < fallbacks.length && fallbacks[tried] === curMirror) {
				tried++;
			}
			if (rel && tried < fallbacks.length) {
				var nextMirror = fallbacks[tried];
				imgEl.setAttribute("data-retry", String(tried + 1));
				imgEl.setAttribute("data-mirror", nextMirror);
				imgEl.src = buildAssetUrl(nextMirror, rel);
				return;
			}
			imgEl.onerror = null;
			imgEl.style.opacity = "0.55";
			imgEl.src = FALLBACK_SVG_URI;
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
					"<div class='ih_icon_frame'><img loading='lazy' crossorigin='anonymous' data-rel='" + escapeHtml(ic.thumb) + "' data-mirror='" + escapeHtml(mirror) + "' data-retry='0' src='" + escapeHtml(url) + "' onerror='onThumbError(this);' /></div>" +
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
			if (!raw || /^([0-9A-Fa-f]{2}[:\-]){5}[0-9A-Fa-f]{2}$/.test(raw)) return [];
			var low = raw.toLowerCase();
			var tokens = [];
			var seen = {};
			function pushTok(tok) {
				if (!tok || tok.length < 2 || seen[tok]) return;
				seen[tok] = true;
				tokens.push(tok);
			}

			for (var key in CLIENT_ALIAS_TOKENS) {
				if (low.indexOf(key) !== -1) {
					var arr = CLIENT_ALIAS_TOKENS[key];
					for (var k = 0; k < arr.length; k++) pushTok(arr[k]);
				}
			}
			var asciiParts = low.split(/[^a-z0-9]+/);
			for (var i = 0; i < asciiParts.length; i++) {
				var p = asciiParts[i];
				if (!p || p.length < 2) continue;
				if (/^(wlan|dhcp|local|lan|wifi|host|desktop|laptop|android|device|\d+)$/.test(p)) continue;
				pushTok(p);
			}
			var cjkMatches = raw.match(/[\u4e00-\u9fa5]{2,8}/g);
			if (cjkMatches) {
				for (var j = 0; j < cjkMatches.length; j++) {
					var seg = cjkMatches[j];
					pushTok(seg);
					if (seg.length > 2) {
						for (var s = 0; s <= seg.length - 2 && s < 6; s++) {
							pushTok(seg.slice(s, s + 2));
						}
					}
				}
			}
			return tokens;
		}

		function renderRecommendations() {
			var bar = E("ih_rec_bar");
			if (!bar) return;
			var searchVal = (E("ih_icon_search").value || "").trim();
			if (searchVal || !iconIndex || !Array.isArray(iconIndex.icons) || !selectedMac) {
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
			var tokens = extractRecommendTokens(target.name);
			if (tokens.length === 0) {
				bar.style.display = "none";
				bar.innerHTML = "";
				return;
			}

			var scored = [];
			var list = iconIndex.icons;
			for (var i = 0; i < list.length; i++) {
				var ic = list[i];
				var nameLow = (ic.name || "").toLowerCase();
				var hayLow = nameLow + " " + (ic.cat || "").toLowerCase() + " " + (ic.py || "").toLowerCase();
				var score = 0;
				for (var t = 0; t < tokens.length; t++) {
					var tok = tokens[t];
					if (nameLow.indexOf(tok) !== -1) {
						score += (tok.length >= 4 ? 5 : 3);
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

			var topN = Math.min(6, scored.length);
			var mirror = activeMirrorKey || "fastly";
			var html = "<span class='ih_rec_label'>猜你想用:</span>";
			for (var k = 0; k < topN; k++) {
				var item = scored[k];
				var url = buildAssetUrl(mirror, item.ic.thumb);
				html += "<span class='ih_rec_chip' title='" + escapeHtml(item.ic.cat + " / " + item.ic.name) + "' onclick='applyCatalogIcon(" + item.rawIdx + ");'>" +
					"<img src='" + escapeHtml(url) + "' data-rel='" + escapeHtml(item.ic.thumb) + "' data-mirror='" + escapeHtml(mirror) + "' data-retry='0' onerror='onThumbError(this);' />" +
					"<span>" + escapeHtml(item.ic.name) + "</span></span>";
			}
			bar.innerHTML = html;
			bar.style.display = "flex";
		}

		function getSelectedClient() {
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].mac === selectedMac) return clientsList[i];
			}
			return null;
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
			E("ih_client_list").innerHTML = "<div class='ih_empty'>正在读取客户端列表...</div>";
			var reqId = makeReqId();
			callApi("list_clients", { "iconhub_req_id": reqId }, 8000, function(res) {
				if (res !== "OK") {
					E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备列表失败: " + escapeHtml(res || "未知错误") + "</div>";
					return;
				}
				fetchTempText("iconhub_clients_" + reqId + ".txt", 8000, function(txt) {
					clientsList = [];
					var lines = txt ? txt.split(/\r?\n/) : [];
					for (var i = 0; i < lines.length; i++) {
						var line = lines[i];
						if (!line) continue;
						var p = line.split("|");
						if (p.length < 5) continue;
						var nm = p.slice(4).join("|");
						var ipVal = (p[1] || "").trim() || "-";
						clientsList.push({
							mac: p[0],
							ip: ipVal,
							online: (p[2] === "1" && ipVal !== "-" && ipVal !== "0.0.0.0"),
							hasIcon: p[3] === "1",
							name: nm || formatMac(p[0]),
							iconUri: ""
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
					loadAllExistingClientIcons();
				}, function(err) {
					E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备缓存失败: " + escapeHtml(err) + "</div>";
				});
			}, function(err) {
				E("ih_client_list").innerHTML = "<div class='ih_empty'>读取设备列表失败: " + escapeHtml(err) + "</div>";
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
					var hay = (c.name + " " + c.ip + " " + macFmt + " " + c.mac).toLowerCase();
					if (hay.indexOf(kw) === -1) continue;
				}
				var actCls = (c.mac === selectedMac) ? " active" : "";
				var dotCls = c.online ? "ih_dot_on" : "ih_dot_off";
				var thumbCls = c.iconUri ? " has-img" : "";
				var thumbHtml = c.iconUri
					? "<img src='" + escapeHtml(c.iconUri) + "' />"
					: (c.hasIcon ? "..." : "默认");
				html.push(
					"<div class='ih_client_item" + actCls + "' onclick='selectClient(\"" + c.mac + "\");'>" +
					"<div class='ih_client_thumb" + thumbCls + "' id='ih_cthumb_" + c.mac + "'>" + thumbHtml + "</div>" +
					"<div class='ih_client_meta'>" +
					"<div class='ih_client_name'><span class='ih_dot " + dotCls + "'></span>" + escapeHtml(c.name) + "</div>" +
					"<div class='ih_client_sub'>" + escapeHtml(c.ip) + " · " + macFmt + "</div>" +
					"</div></div>"
				);
			}
			box.innerHTML = html.length ? html.join("") : "<div class='ih_empty'>无匹配设备</div>";
			updateSelectedBar();
		}

		function selectClient(mac) {
			selectedMac = mac;
			renderClients();
			renderRecommendations();
		}

		function updateSelectedBar() {
			var bar = E("ih_selected_info");
			var targetNameEl = E("ih_target_name");
			var targetAvatarEl = E("ih_target_avatar");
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
			targetNameEl.innerHTML = "目标设备: <span class='ih_dot " + dotCls + "'></span><b>" +
				escapeHtml(target.name) + "</b> <span style='color:var(--ih-text-muted);font-size:11px;'>(" +
				formatMac(target.mac) + ")</span>";
			delBtnTop.style.display = target.hasIcon ? "" : "none";
		}

		function loadAllExistingClientIcons() {
			var needAny = false;
			for (var i = 0; i < clientsList.length; i++) {
				if (clientsList[i].hasIcon && !clientsList[i].iconUri) {
					needAny = true;
					break;
				}
			}
			if (!needAny) return;

			var reqId = makeReqId();
			callApi("get_all_client_icons", { "iconhub_req_id": reqId }, 10000, function(res) {
				if (res !== "OK") return;
				fetchTempText("iconhub_icons_" + reqId + ".txt", 10000, function(txt) {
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
			if (!selectedMac) {
				showToast("请先在左侧点击选择一台设备", "err");
				return;
			}
			var ic = iconIndex && iconIndex.icons[iconIdx];
			if (!ic) return;

			var targetMac = selectedMac;
			var targetSize = parseInt(E("ih_icon_size").value, 10) || 128;
			var imgUrl = buildAssetUrl(activeMirrorKey || "fastly", ic.thumb);

			applyBusy = true;
			showToast("正在编码并应用「" + ic.name + "」...", "info");

			var img = new Image();
			img.crossOrigin = "anonymous";
			img.onload = function() {
				try {
					var dataUri = encodeImageElementToDataUri(img, targetSize);
					submitIconToRouter(targetMac, dataUri, ic.name);
				} catch (e) {
					fallbackProxyAndApply(imgUrl, targetMac, targetSize, ic.name);
				}
			};
			img.onerror = function() {
				fallbackProxyAndApply(imgUrl, targetMac, targetSize, ic.name);
			};
			img.src = imgUrl;
		}

		function fallbackProxyAndApply(imgUrl, targetMac, targetSize, iconName) {
			showToast("直连跨域受限，正在通过路由器中转拉取「" + iconName + "」...", "info");
			var reqId = makeReqId();
			callApi("proxy_fetch", { "iconhub_proxy_url": imgUrl, "iconhub_req_id": reqId }, 18000, function(res) {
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
							submitIconToRouter(targetMac, outUri, iconName);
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
			var inp = E("ih_local_file");
			inp.value = "";
			inp.click();
		}

		function onLocalFileChange(inputEl) {
			var file = inputEl && inputEl.files && inputEl.files[0];
			if (!file) return;
			uploadFileName = (file.name || "本地图标").replace(/\.[^.]+$/, "");
			var reader = new FileReader();
			reader.onload = function(ev) {
				var img = new Image();
				img.onload = function() {
					uploadImageEl = img;
					var target = getSelectedClient();
					E("ih_up_target_label").innerText = target
						? (target.name + " (" + formatMac(target.mac) + ")")
						: formatMac(selectedMac);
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
		}

		function confirmUploadModal() {
			if (!uploadImageEl || !selectedMac || applyBusy) return;
			var targetSize = parseInt(E("ih_icon_size").value, 10) || 128;
			var fill = E("ih_up_fill_bg").checked;
			var scalePct = parseInt(E("ih_up_scale").value, 10) || 78;
			var uri = encodeImageElementToDataUri(uploadImageEl, targetSize, {
				fillBg: fill ? "#F3F3F5" : "",
				fillRatio: scalePct / 100
			});
			var label = uploadFileName || "本地图标";
			var mac = selectedMac;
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
				timeout: 12000,
				success: function(res) {
					if (typeof onSuccess === "function") onSuccess(res);
				},
				error: function(xhr, status) {
					if (typeof onError === "function") onError(status || "applyapp failed");
				}
			});
		}

		function submitIconToRouter(targetMac, dataUri, iconName) {
			if (dataUri.length > 65536) {
				applyBusy = false;
				showToast("图标导出体积过大 (" + dataUri.length + "B)，请将导出尺寸改为 96x96 或 64x64", "err");
				return;
			}
			nativeApplyUserIcon({
				"action_mode": "apply",
				"custom_usericon": targetMac + ">" + dataUri
			}, function() {
				applyBusy = false;
				for (var i = 0; i < clientsList.length; i++) {
					if (clientsList[i].mac === targetMac) {
						clientsList[i].hasIcon = true;
						clientsList[i].iconUri = dataUri;
						break;
					}
				}
				renderClients();
				var kb = (dataUri.length / 1024).toFixed(1);
				showToast("已将「" + iconName + "」(" + kb + "KB) 应用到 " + formatMac(targetMac) + "，Web 与手机 App 将自动同步。", "ok");
			}, function(err) {
				applyBusy = false;
				showToast("提交写入失败: " + err, "err");
			});
		}

		function deleteSelectedIcon() {
			if (!selectedMac || applyBusy) return;
			if (!confirm("确认清除设备 " + formatMac(selectedMac) + " 的自定义图标并恢复默认吗？")) return;
			applyBusy = true;
			// 提交 <MAC>>noupload 走 handle_upload_icon()，删除 .log 与 MD5 条目的同时强制刷新 usericon_update_time
			nativeApplyUserIcon({
				"action_mode": "apply",
				"custom_usericon": selectedMac + ">noupload"
			}, function() {
				applyBusy = false;
				for (var i = 0; i < clientsList.length; i++) {
					if (clientsList[i].mac === selectedMac) {
						clientsList[i].hasIcon = false;
						clientsList[i].iconUri = "";
						break;
					}
				}
				renderClients();
				showToast("已恢复默认图标。", "ok");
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
						callApi("get_client_icon", { "iconhub_target_mac": item.mac, "iconhub_req_id": reqId }, 5000, function(res) {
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
														<span>图标补完计划</span>
														<span id="ih_ver_badge" class="ih_ver">v0.0.2</span>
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
												<select id="ih_mirror" class="ih_select" onchange="onMirrorSelectChange(); saveConfigAndReload();">
													<option value="auto" selected="selected">自动选择</option>
													<option value="fastly">jsDelivr (Fastly)</option>
													<option value="gcore">jsDelivr (Gcore)</option>
													<option value="cdn">jsDelivr (默认)</option>
													<option value="ghfast">ghfast.top 反代</option>
													<option value="ghproxy">gh-proxy.com 反代</option>
													<option value="raw">GitHub Raw 直连</option>
													<option value="custom">自定义加速前缀</option>
												</select>
												<span id="ih_source_status" style="flex:1;min-width:140px;">初始化中...</span>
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
														<input type="text" id="ih_custom_mirror" class="ih_input" style="width:100%;" placeholder="如 https://ghfast.top 或支持 {url} 占位符的代理模板" />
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
															<span style="display:flex;gap:4px;">
																<input type="button" class="ih_btn_mini" value="修复App索引" title="重建已有图标的 App 同步索引" onclick="repairAppIconIndex();" />
																<input type="button" class="ih_btn_mini" value="刷新" onclick="refreshClients();" />
															</span>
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
	<div id="ih_toast" class="ih_toast" onclick="hideToast();" title="点击关闭"></div>
	<input type="file" id="ih_local_file" accept="image/*" style="display:none;" onchange="onLocalFileChange(this);" />
	<div id="ih_upload_modal" class="ih_modal_mask">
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
	<div id="footer"></div>
</body>
</html>
