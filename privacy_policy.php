<?php
use XoopsModules\Tadtools\Utility;
/*-----------引入檔案區--------------*/
$GLOBALS['xoopsOption']['template_main'] = 'tad_sitemap_index.tpl';
require __DIR__ . '/header.php';
require_once XOOPS_ROOT_PATH . '/header.php';
$css_file = __DIR__ . '/css/module.css';
$css_ver  = file_exists($css_file) ? filemtime($css_file) : 1;
$xoTheme->addStylesheet(XOOPS_URL . '/modules/tad_sitemap/css/module.css?v=' . $css_ver);
$op = 'privacy_policy';

$breadcrumbs[] = ['text' => '', 'url' => XOOPS_URL];
$breadcrumbs[] = ['text' => _MD_TADSITEMA_SMNAME2, 'url' => XOOPS_URL . '/modules/tad_sitemap/privacy_policy.php'];
/*-----------秀出結果區--------------*/
$xoopsTpl->assign('now_op', $op);
$xoopsTpl->assign('xoops_pagetitle', _MD_TADSITEMA_SMNAME2);
$xoopsTpl->assign('toolbar', Utility::toolbar_bootstrap($interface_menu, false, $interface_icon));

$Breadcrumb = Utility::generateBreadcrumb($breadcrumbs, ['home_icon' => true, 'len' => 90]);
$xoopsTpl->assign('Breadcrumb', $Breadcrumb);
require_once XOOPS_ROOT_PATH . '/footer.php';
