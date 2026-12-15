<?php
xoops_loadLanguage('admin_common', 'tadtools');

//tad_sitemap-edit
define('_MA_TADSITEMAP_MID', 'Module ID');
define('_MA_TADSITEMAP_NAME', 'Name');
define('_MA_TADSITEMAP_URL', 'URL');
define('_MA_TADSITEMAP_DESCRIPTION', 'Description');
define('_MA_TADSITEMAP_LAST_UPDATE', 'Last Update');
define('_MA_TADSITEMAP_SORT', 'Weight');
define('_MA_TADSITEMAP_INPUT_DESC', 'Please input the description');
define('_MA_TADSITEMAP_AUTO_IMPORT', 'Auto Detect Site Map');
define('_MA_TADSITEMAP_CLEAR_IMPORT', 'Clear existing data and automatically detect the sitemap.');
define('_MA_TADSITEMAP_HOMEPAGE', 'Homepage');
define('_MA_TADSITEMAP_CLEAN', 'Empty items will not be displayed');
define('_MA_TADSITEMAP_MODULE_NAME', 'Module Name');
define('_MA_TADSITEMAP_ITEM_CONFIG', 'Sitemap Items');
define('_MA_TADSITEMAP_ADMIN_DESC', 'Manage the display names and descriptions of active modules in the front-end Site Map. Leave a name blank to hide that item.');
define('_MA_TADSITEMAP_FILTER_PLACEHOLDER', 'Filter by module name, item name, or URL...');
define('_MA_TADSITEMAP_FILTER_LABEL', 'Filter sitemap items');
define('_MA_TADSITEMAP_FILTER_CLEAR', 'Clear');
define('_MA_TADSITEMAP_SUMMARY_COUNT', '%1$d modules · %2$d items');
define('_MA_TADSITEMAP_ITEM_COUNT', '%d items');
define('_MA_TADSITEMAP_NO_ITEMS', 'No sub-items');
define('_MA_TADSITEMAP_EMPTY_HINT', 'No sitemap items have been generated yet. Click a button below to auto-detect active modules.');
define('_MA_TADSITEMAP_NO_MATCH', 'No matching modules or sitemap items found.');

//Settings check
define('_MA_TADSITEMAP_SETTING_CHECK', 'Site Settings Check');
define('_MA_TADSITEMAP_NAV_LINK_TEXT', 'The navigation bar does not have a "Site Map" link:');
define('_MA_TADSITEMAP_NAV_LINK_BTN', 'Add to Navigation Bar');
define('_MA_TADSITEMAP_LINK_ENABLE_TEXT', 'The navigation bar has a "Site Map" link, but it is not enabled:');
define('_MA_TADSITEMAP_LINK_ENABLE_BTN', 'Enable Link');
define('_MA_TADSITEMAP_PROFILE', '"Allow New Member Registration" is currently enabled. You may go to <a href="' . XOOPS_URL . '/modules/system/admin.php?fct=preferences&amp;op=show&amp;confcat_id=2" target="_blank" rel="noopener noreferrer">System Preferences (opens in a new window)</a> to disable it if not needed.');
define('_MA_TADSITEMAP_XOOPS_CSS', '<code>%2$s</code> still has %1$s occurrences of <code>px</code> or <code>pt</code> font-size units; consider using relative units (e.g. <code>rem</code>).');
define('_MA_TADSITEMAP_THEME_FS_WARN', 'Theme "%s" currently uses <code>%s</code> as its default font size; consider switching to relative units (e.g. <code>rem</code>).');
define('_MA_TADSITEMAP_COMMENT_WARN', 'Module "%s" currently has comments enabled; consider disabling if not needed.');
define('_MA_TADSITEMAP_FACEBOOK_WARN', 'Module "%s" currently has Facebook comments enabled; review for accessibility requirements.');
define('_MA_TADSITEMAP_TAD_WEB_FB_WARN', 'Tad Web "%s" (%s) has Facebook comments enabled; review for accessibility requirements.');
