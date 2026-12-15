<?php
use Xmf\Request;
use XoopsModules\Tadtools\Utility;
/*-----------引入檔案區--------------*/
$GLOBALS['xoopsOption']['template_main'] = 'tad_sitemap_index.tpl';
require __DIR__ . '/header.php';
require_once XOOPS_ROOT_PATH . '/header.php';

$css_file = __DIR__ . '/css/module.css';
$css_ver  = file_exists($css_file) ? filemtime($css_file) : 1;
$xoTheme->addStylesheet(XOOPS_URL . '/modules/tad_sitemap/css/module.css?v=' . $css_ver);

$breadcrumbs[] = ['text' => '', 'url' => XOOPS_URL];
$breadcrumbs[] = ['text' => _MD_TADSITEMA_SMNAME1, 'url' => XOOPS_URL . '/modules/tad_sitemap/index.php'];
/*-----------執行動作判斷區----------*/
$op = Request::getString('op');

switch ($op) {

    default:
        show_sitemap();
        $op = 'show_sitemap';
        break;

}

/*-----------秀出結果區--------------*/
$xoopsTpl->assign('now_op', $op);
$xoopsTpl->assign('xoops_pagetitle', _MD_TADSITEMA_SMNAME1);
$xoopsTpl->assign('toolbar', Utility::toolbar_bootstrap($interface_menu, false, $interface_icon));

$Breadcrumb = Utility::generateBreadcrumb($breadcrumbs, ['home_icon' => true, 'len' => 90]);
$xoopsTpl->assign('Breadcrumb', $Breadcrumb);
require_once XOOPS_ROOT_PATH . '/footer.php';

/*-----------功能函數區--------------*/

//列出所有tad_sitemap資料
function show_sitemap()
{
    global $xoopsDB, $xoopsTpl, $xoopsModuleConfig;

    $myts = \MyTextSanitizer::getInstance();

    $sql    = 'SELECT * FROM `' . $xoopsDB->prefix('modules') . '` WHERE `isactive`=1 AND `hasmain`=1 AND `weight`!=0 ORDER BY `weight`,`last_update`';
    $result = Utility::query($sql) or Utility::web_error($sql, __FILE__, __LINE__);

    // 一次讀取全部導覽項目並依 mid 分組，避免迴圈內 N+1 查詢
    $sql2    = 'SELECT * FROM `' . $xoopsDB->prefix('tad_sitemap') . '` ORDER BY `mid`, `sort`';
    $result2 = Utility::query($sql2) or Utility::web_error($sql2, __FILE__, __LINE__);

    $sitemap_by_mid = [];
    while (false !== ($all2 = $xoopsDB->fetchArray($result2))) {
        $sitemap_by_mid[(int) $all2['mid']][] = [
            'mid'         => (int) $all2['mid'],
            'name'        => $myts->htmlSpecialChars((string) $all2['name']),
            'url'         => $myts->htmlSpecialChars((string) $all2['url']),
            'description' => $myts->htmlSpecialChars((string) $all2['description']),
            'last_update' => $all2['last_update'],
            'sort'        => (int) $all2['sort'],
        ];
    }

    $all_content = [];
    while (false !== ($all = $xoopsDB->fetchArray($result))) {
        $mid  = (int) $all['mid'];
        $item = [];
        foreach ($sitemap_by_mid[$mid] ?? [] as $row) {
            $row['mod_name'] = $all['name'];
            $item[]          = $row;
        }
        $all['item'] = $item;

        $all_content[] = $all;
    }

    $xoopsTpl->assign('action', htmlspecialchars($_SERVER['PHP_SELF'], ENT_QUOTES, 'UTF-8'));
    $xoopsTpl->assign('all_content', $all_content);
    $xoopsTpl->assign('about_site', $xoopsModuleConfig['about_site'] ?? '');
}
