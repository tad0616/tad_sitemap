<h2><{$smarty.const._MD_TADSITEMA_SMNAME1}></h2>

<p>本站以無障礙網頁設計的原則建置，提供便捷鍵 ( Accesskey，也稱為快速鍵 ) 的設定，使用鍵盤也能快速瀏覽。</p>
<p>本網站的便捷鍵（按住鍵盤 "<kbd>Alt</kbd> 鍵"不放，再按 "英文字母鍵"，不同瀏覽器快速鍵觸發方式略有不同請參考下方），由上而下設定如下：</p>
<p>

    ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>U</kbd>：導覽工具列。<br />
    <{* 依佈景實際有無左、右區塊，決定是否顯示該區域的便捷鍵說明 *}>
    <{assign var="has_left_blocks" value=false}>
    <{assign var="has_right_blocks" value=false}>
    <{if $xoBlocks.canvas_left|default:false}><{assign var="has_left_blocks" value=true}><{/if}>
    <{if $xoBlocks.canvas_right|default:false}><{assign var="has_right_blocks" value=true}><{/if}>
    <{if $theme_type=='theme_type_1'}>
        <{if $has_left_blocks or $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        <{/if}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
    <{elseif $theme_type=='theme_type_2'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_left_blocks or $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
        <{/if}>
    <{elseif $theme_type=='theme_type_3'}>
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        <{/if}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方各種功能區塊。<br />
        <{/if}>
    <{elseif $theme_type=='theme_type_4'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>S</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
        <{/if}>
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方各種功能區塊。<br />
        <{/if}>
    <{elseif $theme_type=='theme_type_5'}>
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        <{/if}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
        <{/if}>
    <{elseif $theme_type=='theme_type_6'}>
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域1，包含網頁左方區域1各種功能區塊。<br />
        <{/if}>
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：左邊區域2，包含網頁左方區域2各種功能區塊。<br />
        <{/if}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
    <{elseif $theme_type=='theme_type_7'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：右邊區域1，包含網頁右方區域1各種功能區塊。<br />
        <{/if}>
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域2，包含網頁右方區域2各種功能區塊。<br />
        <{/if}>
    <{elseif $theme_type=='theme_type_8'}>
        <{if $has_left_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：上方區域，包含網頁上方區域各種功能區塊。<br />
        <{/if}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        <{if $has_right_blocks}>
            ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方區域各種功能區塊。<br />
        <{/if}>
    <{/if}>
</p>
<p>不同瀏覽器的<kbd>快速鍵</kbd>觸發方式略有不同（常見是 <kbd>Alt</kbd> + <kbd>快速鍵</kbd>）：</p>
<ul>
    <li>Windows IE/Edge、Chrome → <kbd>Alt</kbd> + <kbd>快速鍵</kbd></li>
    <li>Windows Firefox → <kbd>Shift</kbd> + <kbd>Alt</kbd> +<kbd>快速鍵</kbd></li>
    <li>macOS Safari / Firefox → <kbd>Control</kbd> + <kbd>Option</kbd> + <kbd>快速鍵</kbd></li>
    <li>macOS Chrome → <kbd>Control</kbd> + <kbd>Option</kbd> +<kbd>快速鍵</kbd></li>
</ul>

<{* ===== 輪播圖操作說明（無障礙鍵盤操作）===== *}>
<section class="carousel-guide" aria-labelledby="carousel-guide-title">
    <h3 id="carousel-guide-title" class="carousel-guide__title">
        <i class="fa fa-images" aria-hidden="true"></i> 輪播圖操作說明
    </h3>
    <p class="carousel-guide__intro">
        本網站若有使用包含多張圖片的輪播區，其鍵盤操作方式如下：
    </p>
    <ol class="carousel-guide__list">
        <li>
            使用 <kbd>Tab</kbd> 鍵可進入輪播區，依序聚焦
            <strong>暫停鍵</strong>、<strong>圖片連結</strong>與<strong>頁面指示圈</strong>。
        </li>
        <li>
            聚焦於下方頁面指示圈時，可使用
            <kbd>←</kbd> <kbd>→</kbd> 左右方向鍵切換至其他輪播頁，
            並以 <kbd>Enter</kbd> 鍵前往該頁。
        </li>
        <li>
            於圖片區域可使用 <kbd>←</kbd> <kbd>→</kbd> 左右方向鍵切換
            <strong>上一張</strong>／<strong>下一張</strong>。
        </li>
    </ol>
</section>

<{if $menu_var|default:false}>
<h3>導覽列</h3>
    <ul>
        <{foreach from=$menu_var key=k item=menu}>
            <li><a href="<{$menu.url}>" title="點此可連至「<{$menu.title}>」"><{$menu.title}></a></li>
        <{/foreach}>
    </ul>
<{/if}>
<{*
id
title
url
target
icon
img
status
link_cate_name
link_cate_sn
read_group
submenu
*}>
<h3>內容模組頁面</h3>
<{if $all_content|default:false}>
    <{assign var="i" value=0}>
    <nav aria-label="站點地圖導航">
        <ul class="sitemap-list">
            <{foreach from=$all_content item=map}>
                <{assign var="i" value=$i+1}>
                <{assign var="j" value=0}>
                <li class="sitemap-category">
                    <h3 id="sitemap-section-<{$i|default:''}>" class="sitemap-heading"><{$i|default:''}>. <{$map.name}></h3>
                    <{if $map.item|default:false}>
                        <ul class="sitemap-items" aria-labelledby="sitemap-section-<{$i|default:''}>">
                            <{foreach from=$map.item item=sub}>
                                <{if $sub.name|default:false}>
                                    <{assign var="j" value=$j+1}>
                                    <li class="sitemap-item">
                                        <span class="badge badge-dark bg-dark"><{$i|default:''}>-<{$j|default:''}></span>
                                        <a href="<{$xoops_url}>/modules/<{$map.dirname}>/<{$sub.url}>" title="點此可連至「<{$sub.name}>」頁面">
                                            <{$sub.name}>
                                            <{if $sub.description|default:false}>
                                                <span class="sitemap-description">: <{$sub.description}></span>
                                            <{/if}>
                                        </a>
                                    </li>
                                <{/if}>
                            <{/foreach}>
                        </ul>
                    <{/if}>
                </li>
            <{/foreach}>
        </ul>
    </nav>

    <style>
        .sitemap-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sitemap-category {
            margin-bottom: 1.5rem;
        }
        .sitemap-heading {
            margin-bottom: 0.5rem;
            font-size: 1.25rem;
            font-weight: 600;
            color: #333;
            border-bottom: 1px solid #ddd;
            padding-bottom: 0.25rem;
        }
        .sitemap-items {
            list-style: none;
            padding-left: 1.5rem;
            margin-top: 0.5rem;
        }
        .sitemap-item {
            margin-bottom: 0.5rem;
            line-height: 1.5;
        }
        .sitemap-item a {
            text-decoration: none;
        }
        .sitemap-item a:hover, .sitemap-item a:focus {
            text-decoration: underline;
            outline: 2px solid transparent;
            outline-offset: 2px;
        }
        .sitemap-item a:focus {
            outline-color: #003D7A;
        }
        .sitemap-description {
            color: #555;
        }
        .badge {
            margin-right: 0.5rem;
        }

    .carousel-guide {
        margin: 1.5rem 0;
        padding: 1.25rem 1.5rem;
        background: #f5f9ff;
        border-left: 4px solid #003D7A;
        border-radius: 6px;
    }
    .carousel-guide__title {
        margin: 0 0 0.75rem;
        font-size: 1.2rem;
        font-weight: 600;
        color: #003D7A;
    }
    .carousel-guide__title .fa {
        margin-right: 0.35rem;
    }
    .carousel-guide__intro {
        margin: 0 0 0.75rem;
        color: #333;
    }
    .carousel-guide__list {
        margin: 0;
        padding-left: 1.5rem;
        color: #333;
        line-height: 1.8;
    }
    .carousel-guide__list li {
        margin-bottom: 0.5rem;
    }
    .carousel-guide__list li:last-child {
        margin-bottom: 0;
    }
    /* 按鍵標示樣式（若佈景主題未定義 kbd 樣式時的後援） */
    .carousel-guide kbd {
        display: inline-block;
        min-width: 1.6em;
        padding: 0.1em 0.45em;
        font-family: inherit;
        font-size: 0.9em;
        line-height: 1.4;
        text-align: center;
        color: #212529;
        background: #fff;
        border: 1px solid #adb5bd;
        border-bottom-width: 2px;
        border-radius: 4px;
        box-shadow: 0 1px 0 rgba(0, 0, 0, 0.1);
    }
    /* 深色模式支援 */
    @media (prefers-color-scheme: dark) {
        .carousel-guide {
            background: #1a2332;
            border-left-color: #6ea8ff;
        }
        .carousel-guide__title { color: #6ea8ff; }
        .carousel-guide__intro,
        .carousel-guide__list { color: #e0e0e0; }
        .carousel-guide kbd {
            color: #e0e0e0;
            background: #2a3444;
            border-color: #555;
        }
    }
    </style>

<{else}>
    <{if $smarty.session.tad_sitemap_adm|default:false}>
        <div class="jumbotron bg-light p-5 rounded-lg m-3 text-center">
            <a href="<{$xoops_url}>/modules/tad_sitemap/admin/main.php" class="btn btn-info"><i class="fa fa-square-plus" aria-hidden="true"></i>  <{$smarty.const._TAD_ADD}></a>
        </div>
    <{/if}>
<{/if}>