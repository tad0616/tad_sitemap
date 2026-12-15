<?php

use Xmf\Request;
use XoopsModules\Tadtools\Utility;
/*-----------引入檔案區--------------*/

$xoopsOption['template_main'] = 'tad_sitemap_admin.tpl';
require_once __DIR__ . '/header.php';

/*-----------執行動作判斷區----------*/
$op     = Request::getString('op');
$mode   = Request::getString('mode');
$menuid = Request::getInt('menuid');

switch ($op) {

    //替換資料
    case 'auto_sitemap':
        if ('POST' !== $_SERVER['REQUEST_METHOD'] || !$GLOBALS['xoopsSecurity']->check()) {
            $error = implode('<br>', $GLOBALS['xoopsSecurity']->getErrors());
            redirect_header($_SERVER['PHP_SELF'], 3, $error ?: _TAD_PERMISSION_DENIED);
        }
        auto_sitemap($mode);
        header("location: {$_SERVER['PHP_SELF']}");
        exit;

    //更新資料
    case 'update_tad_sitemap':
        if ('POST' !== $_SERVER['REQUEST_METHOD'] || !$GLOBALS['xoopsSecurity']->check()) {
            $error = implode('<br>', $GLOBALS['xoopsSecurity']->getErrors());
            redirect_header($_SERVER['PHP_SELF'], 3, $error ?: _TAD_PERMISSION_DENIED);
        }
        update_tad_sitemap();
        header("location: {$_SERVER['PHP_SELF']}");
        exit;

    //自動加入導覽列
    case 'add2nav':
        if ('POST' !== $_SERVER['REQUEST_METHOD'] || !$GLOBALS['xoopsSecurity']->check()) {
            $error = implode('<br>', $GLOBALS['xoopsSecurity']->getErrors());
            redirect_header($_SERVER['PHP_SELF'], 3, $error ?: _TAD_PERMISSION_DENIED);
        }
        add2nav();
        header("location: {$_SERVER['PHP_SELF']}");
        exit;

    //自動啟用導覽列連結
    case 'enable4nav':
        if ('POST' !== $_SERVER['REQUEST_METHOD'] || !$GLOBALS['xoopsSecurity']->check()) {
            $error = implode('<br>', $GLOBALS['xoopsSecurity']->getErrors());
            redirect_header($_SERVER['PHP_SELF'], 3, $error ?: _TAD_PERMISSION_DENIED);
        }
        enable4nav($menuid);
        header("location: {$_SERVER['PHP_SELF']}");
        exit;

    default:
        list_tad_sitemap();
        check_site_settings();
        $op = 'list_tad_sitemap';
        break;
}

/*-----------秀出結果區--------------*/
$xoopsTpl->assign('now_op', $op);
require_once __DIR__ . '/footer.php';

/*-----------功能函數區--------------*/

//更新tad_sitemap資料
function update_tad_sitemap()
{
    global $xoopsDB;
    if (!$_SESSION['tad_sitemap_adm']) {
        redirect_header($_SERVER['PHP_SELF'], 3, _TAD_PERMISSION_DENIED);
    }

    $names        = Request::getArray('name', [], 'POST');
    $descriptions = Request::getArray('description', [], 'POST');
    $now          = date('Y-m-d H:i:s', xoops_getUserTimestamp(time()));

    foreach ($names as $mid => $item) {
        if (!is_array($item)) {
            continue;
        }
        foreach ($item as $sort => $name) {
            $description = isset($descriptions[$mid][$sort]) ? (string) $descriptions[$mid][$sort] : '';

            $sql = 'UPDATE `' . $xoopsDB->prefix('tad_sitemap') . '` SET
            `name` = ?,
            `description` = ?,
            `last_update` = ?
            WHERE `mid` = ? AND `sort` = ?';
            Utility::query($sql, 'sssii', [(string) $name, $description, $now, (int) $mid, (int) $sort]) or Utility::web_error($sql, __FILE__, __LINE__);
        }
    }
}

//列出所有tad_sitemap資料
function list_tad_sitemap()
{
    global $xoopsDB, $xoopsTpl;

    $myts = \MyTextSanitizer::getInstance();

    $sql    = 'SELECT * FROM `' . $xoopsDB->prefix('modules') . '` WHERE `isactive`=? AND `hasmain`=? AND `weight`!=? ORDER BY `weight`, `last_update`';
    $result = Utility::query($sql, 'iii', [1, 1, 0]) or Utility::web_error($sql, __FILE__, __LINE__);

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

    $all_content      = [];
    $total_item_count = 0;
    while (false !== ($all = $xoopsDB->fetchArray($result))) {
        $mid  = (int) $all['mid'];
        $item = [];
        foreach ($sitemap_by_mid[$mid] ?? [] as $row) {
            $row['mod_name'] = $all['name'];
            $item[]          = $row;
        }
        $item_count              = count($item);
        $total_item_count       += $item_count;
        $all['item']             = $item;
        $all['item_count']       = $item_count;
        $all['item_count_label'] = sprintf(_MA_TADSITEMAP_ITEM_COUNT, $item_count);

        $all_content[] = $all;
    }

    $module_count = count($all_content);
    $xoopsTpl->assign('action', htmlspecialchars($_SERVER['PHP_SELF'], ENT_QUOTES, 'UTF-8'));
    $xoopsTpl->assign('all_content', $all_content);
    $xoopsTpl->assign('module_count', $module_count);
    $xoopsTpl->assign('total_item_count', $total_item_count);
    $xoopsTpl->assign('summary_count_text', sprintf(_MA_TADSITEMAP_SUMMARY_COUNT, $module_count, $total_item_count));
    $xoopsTpl->assign('token_form', $GLOBALS['xoopsSecurity']->getTokenHTML());
}

//網站導覽
function auto_sitemap($mode = '')
{
    global $xoopsDB;
    $sql    = 'SELECT * FROM `' . $xoopsDB->prefix('modules') . '` WHERE `isactive`=1 AND `hasmain`=1 AND `weight`!=0 ORDER BY `weight`,`last_update`';
    $result = Utility::query($sql) or Utility::web_error($sql, __FILE__, __LINE__);

    while (false !== ($all = $xoopsDB->fetchArray($result))) {
        $i = get_submenu($all['dirname'], $all['mid']);
        get_tad_menu($mode, $all['dirname'], $all['mid'], $i);
    }
}

function get_submenu($dirname = '', $mid = '')
{
    global $xoopsDB;

    $moduleHandler = xoops_getHandler('module');
    $xoopsModule   = $moduleHandler->getByDirname($dirname);
    if (!is_object($xoopsModule)) {
        return 1;
    }
    $interface_menu = $xoopsModule->subLink();
    $now            = date('Y-m-d H:i:s');
    $i              = 1;
    if (is_array($interface_menu)) {
        foreach ($interface_menu as $menu) {
            $name = $menu['name'] ?? '';
            $url  = $menu['url'] ?? '';

            if ($name) {
                $sql = 'REPLACE INTO `' . $xoopsDB->prefix('tad_sitemap') . '` (`mid`, `name`, `url`, `description`, `last_update`, `sort`) VALUES (?, ?, ?, ?, ?, ?)';
                Utility::query($sql, 'issssi', [(int) $mid, $name, $url, '', $now, $i]) or Utility::web_error($sql, __FILE__, __LINE__);
                $i++;
            }
        }
    }

    return $i;
}

function get_tad_menu($mode = '', $dirname = '', $mid = '', $i = 0)
{
    global $xoopsDB, $xoopsConfig;

    if ($mode == 'clear') {
        $sql = "DELETE FROM `" . $xoopsDB->prefix('tad_sitemap') . "` WHERE `mid`=?";
        Utility::query($sql, 'i', [$mid]) or Utility::web_error($sql, __FILE__, __LINE__);
    }

    $language_file       = XOOPS_ROOT_PATH . "/modules/{$dirname}/language/{$xoopsConfig['language']}/main.php";
    $interface_file      = XOOPS_ROOT_PATH . "/modules/{$dirname}/interface.php";
    $interface_menu_file = XOOPS_ROOT_PATH . "/modules/{$dirname}/interface_menu.php";

    if (file_exists($interface_file) || file_exists($interface_menu_file)) {
        if (file_exists($language_file)) {
            require_once $language_file;
        }
        $interface_menu = [];
        if (file_exists($interface_file)) {
            require $interface_file;
        } elseif (file_exists($interface_menu_file)) {
            require $interface_menu_file;
        }

        $now = date('Y-m-d H:i:s');
        if (!is_array($interface_menu)) {
            return;
        }
        foreach ($interface_menu as $name => $data) {
            if (is_array($data)) {
                foreach ($data as $name2 => $url) {
                    if (is_array($url)) {
                        foreach ($url as $name3 => $url2) {
                            if ($name3) {
                                $sql = 'REPLACE INTO `' . $xoopsDB->prefix('tad_sitemap') . '` (`mid`, `name`, `url`, `description`, `last_update`, `sort`) VALUES (?, ?, ?, ?, ?, ?)';
                                Utility::query($sql, 'issssi', [$mid, $name . '/' . $name2 . '/' . $name3, $url2, '', $now, $i]) or Utility::web_error($sql, __FILE__, __LINE__);

                                $i++;
                            }
                        }
                    } else {
                        if ($name2) {
                            $sql = 'REPLACE INTO `' . $xoopsDB->prefix('tad_sitemap') . '` (`mid`, `name`, `url`, `description`, `last_update`, `sort`) VALUES (?, ?, ?, ?, ?, ?)';
                            Utility::query($sql, 'issssi', [$mid, $name . '/' . $name2, $url, '', $now, $i]) or Utility::web_error($sql, __FILE__, __LINE__);

                            $i++;
                        }
                    }
                }
            } else {
                if ($name) {
                    $sql = 'REPLACE INTO `' . $xoopsDB->prefix('tad_sitemap') . '` (`mid`, `name`, `url`, `description`, `last_update`, `sort`) VALUES (?, ?, ?, ?, ?, ?)';
                    Utility::query($sql, 'issssi', [$mid, $name, $data, '', $now, $i]) or Utility::web_error($sql, __FILE__, __LINE__);
                    $i++;
                }
            }
        }
    }
}

//檢查資料表是否存在
function tad_sitemap_table_exists($table_name)
{
    global $xoopsDB;
    $sql    = 'SELECT 1 FROM `information_schema`.`TABLES` WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = ? LIMIT 1';
    $result = Utility::query($sql, 's', [$xoopsDB->prefix($table_name)]);

    return $result && false !== $xoopsDB->fetchRow($result);
}

//檢查網站與導覽相關設定（純唯讀檢查，不自動修改資料庫）
function check_site_settings()
{
    global $xoopsDB, $xoopsTpl, $xoopsConfig;

    $check_notices = [];

    // 1. 檢查導覽列是否已加入並啟用「網站導覽」連結
    $has_tad_themes_menu = tad_sitemap_table_exists('tad_themes_menu');
    $nav_menuid          = 0;
    $nav_status          = 0;
    if ($has_tad_themes_menu) {
        $sql    = 'SELECT `menuid`, `status`, `of_level` FROM `' . $xoopsDB->prefix('tad_themes_menu') . '` WHERE `itemurl` LIKE ?';
        $result = Utility::query($sql, 's', ['%/modules/tad_sitemap%']) or Utility::web_error($sql, __FILE__, __LINE__);
        $row    = $xoopsDB->fetchRow($result);
        if (is_array($row)) {
            $nav_menuid = (int) $row[0];
            $nav_status = (int) $row[1];
            $of_level   = (int) $row[2];
            if ($nav_status === 1 && $of_level !== 0) {
                $sql2    = 'SELECT `status` FROM `' . $xoopsDB->prefix('tad_themes_menu') . '` WHERE `menuid` = ?';
                $result2 = Utility::query($sql2, 'i', [$of_level]) or Utility::web_error($sql2, __FILE__, __LINE__);
                $row2    = $xoopsDB->fetchRow($result2);
                $nav_status = is_array($row2) ? (int) $row2[0] : 0;
            }
        }
    }
    $xoopsTpl->assign('has_tad_themes_menu', $has_tad_themes_menu);
    $xoopsTpl->assign('nav_menuid', $nav_menuid);
    $xoopsTpl->assign('nav_status', $nav_status);

    // 2. 檢查「允許新會員註冊」
    $sql    = 'SELECT `conf_value` FROM `' . $xoopsDB->prefix('config') . '` WHERE `conf_name` = ?';
    $result = Utility::query($sql, 's', ['allow_register']) or Utility::web_error($sql, __FILE__, __LINE__);
    $row    = $xoopsDB->fetchRow($result);
    if (is_array($row) && !empty($row[0])) {
        $check_notices[] = _MA_TADSITEMAP_PROFILE;
    }

    // 3. 檢查 xoops.css 是否殘留 px/pt 字型單位
    $xoops_css_file = XOOPS_ROOT_PATH . '/xoops.css';
    if (file_exists($xoops_css_file)) {
        $css = (string) file_get_contents($xoops_css_file);
        $num = (int) preg_match_all('/font-size:\s?(\d*)(px|pt)/U', $css, $matches);
        if ($num > 0) {
            $check_notices[] = sprintf(_MA_TADSITEMAP_XOOPS_CSS, $num, htmlspecialchars($xoops_css_file, ENT_QUOTES, 'UTF-8'));
        }
    }

    // 4. 唯讀檢查預設佈景的字型尺寸單位（px/pt）
    $default_theme = (string) ($xoopsConfig['theme_set'] ?? '');
    if ('' !== $default_theme && tad_sitemap_table_exists('tad_themes')) {
        $sql    = 'SELECT `theme_name`, `font_size` FROM `' . $xoopsDB->prefix('tad_themes') . '` WHERE `theme_name` = ?';
        $result = Utility::query($sql, 's', [$default_theme]) or Utility::web_error($sql, __FILE__, __LINE__);
        while (false !== ($row = $xoopsDB->fetchRow($result))) {
            $theme_name = (string) $row[0];
            $font_size  = (string) $row[1];
            if (stripos($font_size, 'pt') !== false || stripos($font_size, 'px') !== false) {
                $check_notices[] = sprintf(
                    _MA_TADSITEMAP_THEME_FS_WARN,
                    htmlspecialchars($theme_name, ENT_QUOTES, 'UTF-8'),
                    htmlspecialchars($font_size, ENT_QUOTES, 'UTF-8')
                );
            }
        }
    }

    // 5. 唯讀檢查模組評論功能是否開啟
    $sql = 'SELECT b.`dirname`
    FROM `' . $xoopsDB->prefix('config') . '` AS a
    JOIN `' . $xoopsDB->prefix('modules') . '` AS b ON a.`conf_modid` = b.`mid`
    WHERE a.`conf_name` = ? AND a.`conf_value` = ?';
    $result = Utility::query($sql, 'ss', ['com_rule', '1']) or Utility::web_error($sql, __FILE__, __LINE__);
    while (false !== ($row = $xoopsDB->fetchRow($result))) {
        $check_notices[] = sprintf(_MA_TADSITEMAP_COMMENT_WARN, htmlspecialchars((string) $row[0], ENT_QUOTES, 'UTF-8'));
    }

    // 6. 唯讀檢查 Facebook 留言框是否開啟
    $result = Utility::query($sql, 'ss', ['facebook_comments_width', '1']) or Utility::web_error($sql, __FILE__, __LINE__);
    while (false !== ($row = $xoopsDB->fetchRow($result))) {
        $check_notices[] = sprintf(_MA_TADSITEMAP_FACEBOOK_WARN, htmlspecialchars((string) $row[0], ENT_QUOTES, 'UTF-8'));
    }

    if (tad_sitemap_table_exists('tad_web_plugins_setup') && tad_sitemap_table_exists('tad_web')) {
        $sql = 'SELECT a.`plugin`, b.`WebName`
        FROM `' . $xoopsDB->prefix('tad_web_plugins_setup') . '` AS a
        JOIN `' . $xoopsDB->prefix('tad_web') . '` AS b ON a.`WebID` = b.`WebID`
        WHERE a.`name` = ? AND a.`value` = ?';
        $result = Utility::query($sql, 'ss', ['use_fb_comments', '1']) or Utility::web_error($sql, __FILE__, __LINE__);
        while (false !== ($row = $xoopsDB->fetchRow($result))) {
            $check_notices[] = sprintf(
                _MA_TADSITEMAP_TAD_WEB_FB_WARN,
                htmlspecialchars((string) $row[1], ENT_QUOTES, 'UTF-8'),
                htmlspecialchars((string) $row[0], ENT_QUOTES, 'UTF-8')
            );
        }
    }

    $xoopsTpl->assign('check_notices', $check_notices);
}

//自動加入網站導覽至導覽列
function add2nav()
{
    global $xoopsDB;
    if (empty($_SESSION['tad_sitemap_adm']) || !tad_sitemap_table_exists('tad_themes_menu')) {
        return;
    }

    $sql    = 'INSERT INTO `' . $xoopsDB->prefix('tad_themes_menu') . '` (`of_level`, `position`, `itemname`, `itemurl`, `status`, `target`, `icon`, `link_cate_name`, `link_cate_sn`, `read_group`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)';
    $params = [0, 1, _MI_TADSITEMA_NAME, XOOPS_URL . '/modules/tad_sitemap/', 1, '', 'fa-code-fork', '', 0, '1,2,3'];
    Utility::query($sql, 'iissssssis', $params) or Utility::web_error($sql, __FILE__, __LINE__);
}

//自動啟用導覽列中的網站導覽連結
function enable4nav($menuid)
{
    global $xoopsDB;
    if (empty($_SESSION['tad_sitemap_adm']) || $menuid <= 0 || !tad_sitemap_table_exists('tad_themes_menu')) {
        return;
    }

    $sql = 'UPDATE `' . $xoopsDB->prefix('tad_themes_menu') . '` SET `status` = ?, `of_level` = 0, `read_group` = ? WHERE `menuid` = ?';
    Utility::query($sql, 'ssi', ['1', '1,2,3', (int) $menuid]) or Utility::web_error($sql, __FILE__, __LINE__);
}
