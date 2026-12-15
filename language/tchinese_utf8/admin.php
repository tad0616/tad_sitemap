<?php
xoops_loadLanguage('admin_common', 'tadtools');

//tad_sitemap-edit
define('_MA_TADSITEMAP_MID', '模組編號');
define('_MA_TADSITEMAP_NAME', '項目名稱');
define('_MA_TADSITEMAP_URL', '連結位置');
define('_MA_TADSITEMAP_DESCRIPTION', '相關說明');
define('_MA_TADSITEMAP_LAST_UPDATE', '最後更新');
define('_MA_TADSITEMAP_SORT', '排序');
define('_MA_TADSITEMAP_INPUT_DESC', '可輸入說明');
define('_MA_TADSITEMAP_AUTO_IMPORT', '自動偵測網站導覽');
define('_MA_TADSITEMAP_CLEAR_IMPORT', '清除現有資料，並自動偵測網站導覽');
define('_MA_TADSITEMAP_HOMEPAGE', '首頁');
define('_MA_TADSITEMAP_CLEAN', '清空表示不顯示該項目');
define('_MA_TADSITEMAP_MODULE_NAME', '模組名稱');
define('_MA_TADSITEMAP_ITEM_CONFIG', '導覽項目設定');
define('_MA_TADSITEMAP_ADMIN_DESC', '管理各已啟用模組於前台「網站導覽」顯示的項目名稱與說明，清空名稱即隱藏該項目。');
define('_MA_TADSITEMAP_FILTER_PLACEHOLDER', '搜尋模組名稱、項目名稱或連結網址…');
define('_MA_TADSITEMAP_FILTER_LABEL', '篩選導覽項目');
define('_MA_TADSITEMAP_FILTER_CLEAR', '清除');
define('_MA_TADSITEMAP_SUMMARY_COUNT', '共 %1$d 個模組・%2$d 個項目');
define('_MA_TADSITEMAP_ITEM_COUNT', '%d 項');
define('_MA_TADSITEMAP_NO_ITEMS', '尚無子項目');
define('_MA_TADSITEMAP_EMPTY_HINT', '尚未建立任何網站導覽項目，請點擊下方按鈕自動偵測已啟用模組。');
define('_MA_TADSITEMAP_NO_MATCH', '找不到符合篩選條件的模組或導覽項目。');

//設定檢查
define('_MA_TADSITEMAP_SETTING_CHECK', '網站設定檢查');
define('_MA_TADSITEMAP_NAV_LINK_TEXT', '導覽列並無「網站導覽」連結：');
define('_MA_TADSITEMAP_NAV_LINK_BTN', '自動加入導覽列');
define('_MA_TADSITEMAP_LINK_ENABLE_TEXT', '導覽列有「網站導覽」連結，但未啟用：');
define('_MA_TADSITEMAP_LINK_ENABLE_BTN', '自動啟用連結');
define('_MA_TADSITEMAP_PROFILE', '目前「允許新會員註冊」為開啟狀態，若不開放註冊可<a href="' . XOOPS_URL . '/modules/system/admin.php?fct=preferences&amp;op=show&amp;confcat_id=2" target="_blank" rel="noopener noreferrer">至系統偏好設定（另開新視窗）</a>將其設為「否」。');
define('_MA_TADSITEMAP_XOOPS_CSS', '<code>%2$s</code> 尚有 %1$s 處使用 <code>px</code> 或 <code>pt</code> 字型單位，建議改為相對單位（如 <code>rem</code>）。');
define('_MA_TADSITEMAP_THEME_FS_WARN', '佈景「%s」目前預設字型尺寸為 <code>%s</code>，建議改為相對單位（如 <code>rem</code>）。');
define('_MA_TADSITEMAP_COMMENT_WARN', '模組「%s」目前已開啟評論功能，若不需要建議至該模組偏好設定關閉。');
define('_MA_TADSITEMAP_FACEBOOK_WARN', '模組「%s」目前已開啟 Facebook 留言框，建議確認無障礙需求後決定是否關閉。');
define('_MA_TADSITEMAP_TAD_WEB_FB_WARN', '多人網頁「%s」的「%s」功能已開啟 Facebook 留言框，建議確認無障礙需求後決定是否關閉。');
