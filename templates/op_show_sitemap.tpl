<h2><{$smarty.const._MD_TADSITEMA_SMNAME1}></h2>

<p>本站以無障礙網頁設計的原則建置，提供便捷鍵 ( Accesskey，也稱為快速鍵 ) 的設定，使用鍵盤也能快速瀏覽。</p>
<p>本網站的便捷鍵（按住鍵盤 "<kbd>Alt</kbd> 鍵"不放，再按 "英文字母鍵"，不同瀏覽器快速鍵觸發方式略有不同請參考下方），由上而下設定如下：</p>
<p>

    ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>U</kbd>：導覽工具列。<br />
    <{if $theme_type=='theme_type_1'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
    <{elseif $theme_type=='theme_type_2'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
    <{elseif $theme_type=='theme_type_3'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方各種功能區塊。<br />
    <{elseif $theme_type=='theme_type_4'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>S</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方各種功能區塊。<br />
    <{elseif $theme_type=='theme_type_5'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域，包含網頁左方各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域，包含網頁右方各種功能區塊。<br />
    <{elseif $theme_type=='theme_type_6'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：左邊區域1，包含網頁左方區域1各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：左邊區域2，包含網頁左方區域2各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
    <{elseif $theme_type=='theme_type_7'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：右邊區域1，包含網頁右方區域1各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：右邊區域2，包含網頁右方區域2各種功能區塊。<br />
    <{elseif $theme_type=='theme_type_8'}>
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>L</kbd>：上方區域，包含網頁上方區域各種功能區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>C</kbd>：主內容區，此區域為網頁主內容區及中間區塊。<br />
        ◎ <kbd><kbd>Alt</kbd></kbd>+ <kbd>B</kbd>：下方區域，包含網頁下方區域各種功能區塊。<br />
    <{/if}>
</p>
<p>不同瀏覽器的<kbd>快速鍵</kbd>觸發方式略有不同（常見是 <kbd>Alt</kbd> + <kbd>快速鍵</kbd>）：</p>
<ul>
    <li>Windows IE/Edge、Chrome → <kbd>Alt</kbd> + <kbd>快速鍵</kbd></li>
    <li>Windows Firefox → <kbd>Shift</kbd> + <kbd>Alt</kbd> +<kbd>快速鍵</kbd></li>
    <li>macOS Safari / Firefox → <kbd>Control</kbd> + <kbd>Option</kbd> + <kbd>快速鍵</kbd></li>
    <li>macOS Chrome → <kbd>Control</kbd> + <kbd>Option</kbd> +<kbd>快速鍵</kbd></li>
</ul>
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
    </style>

<{else}>
    <{if $smarty.session.tad_sitemap_adm|default:false}>
        <div class="jumbotron bg-light p-5 rounded-lg m-3 text-center">
            <a href="<{$xoops_url}>/modules/tad_sitemap/admin/main.php" class="btn btn-info"><i class="fa fa-square-plus" aria-hidden="true"></i>  <{$smarty.const._TAD_ADD}></a>
        </div>
    <{/if}>
<{/if}>