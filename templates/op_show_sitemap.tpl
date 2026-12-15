<header class="sitemap-header">
    <h2 class="sitemap-title"><{$smarty.const._MD_TADSITEMA_SMNAME1}></h2>
    <p class="sitemap-lead">本站以無障礙網頁設計的原則建置，提供便捷鍵 ( Accesskey，也稱為快速鍵 ) 的設定，使用鍵盤也能快速瀏覽。</p>
</header>

<div class="sitemap-panel">
    <p class="sitemap-panel__intro">本網站的便捷鍵（按住鍵盤「<kbd>Alt</kbd> 鍵」不放，再按「英文字母鍵」，不同瀏覽器快速鍵觸發方式略有不同請參考下方），由上而下設定如下：</p>

    <{* 依佈景實際有無左、右區塊，決定是否顯示該區域的便捷鍵說明 *}>
    <{assign var="has_left_blocks" value=false}>
    <{assign var="has_right_blocks" value=false}>
    <{assign var="current_theme_type" value=$theme_type|default:''}>
    <{if $xoBlocks.canvas_left|default:false}><{assign var="has_left_blocks" value=true}><{/if}>
    <{if $xoBlocks.canvas_right|default:false}><{assign var="has_right_blocks" value=true}><{/if}>

    <div class="sitemap-key-grid">
        <div class="sitemap-key-box">
            <h3 class="sitemap-key-box__title"><i class="fa fa-keyboard" aria-hidden="true"></i> 區塊便捷鍵配置</h3>
            <ul class="sitemap-key-list" role="list">
                <li>
                    <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>U</kbd></span>
                    <span class="sitemap-key-desc">導覽工具列。</span>
                </li>
                <{if $current_theme_type=='theme_type_1'}>
                    <{if $has_left_blocks or $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">左邊區域，包含網頁左方各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                <{elseif $current_theme_type=='theme_type_2'}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_left_blocks or $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">右邊區域，包含網頁右方各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{elseif $current_theme_type=='theme_type_3'}>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">左邊區域，包含網頁左方各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">下方區域，包含網頁下方各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{elseif $current_theme_type=='theme_type_4'}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>S</kbd></span>
                            <span class="sitemap-key-desc">右邊區域，包含網頁右方各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">下方區域，包含網頁下方各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{elseif $current_theme_type=='theme_type_5'}>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">左邊區域，包含網頁左方各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">右邊區域，包含網頁右方各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{elseif $current_theme_type=='theme_type_6'}>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">左邊區域1，包含網頁左方區域1各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">左邊區域2，包含網頁左方區域2各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                <{elseif $current_theme_type=='theme_type_7'}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">右邊區域1，包含網頁右方區域1各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">右邊區域2，包含網頁右方區域2各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{elseif $current_theme_type=='theme_type_8'}>
                    <{if $has_left_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>L</kbd></span>
                            <span class="sitemap-key-desc">上方區域，包含網頁上方區域各種功能區塊。</span>
                        </li>
                    <{/if}>
                    <li>
                        <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>C</kbd></span>
                        <span class="sitemap-key-desc">主內容區，此區域為網頁主內容區及中間區塊。</span>
                    </li>
                    <{if $has_right_blocks}>
                        <li>
                            <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>B</kbd></span>
                            <span class="sitemap-key-desc">下方區域，包含網頁下方各種功能區塊。</span>
                        </li>
                    <{/if}>
                <{/if}>
            </ul>
        </div>

        <div class="sitemap-key-box">
            <h3 class="sitemap-key-box__title"><i class="fa fa-globe" aria-hidden="true"></i> 不同瀏覽器快速鍵觸發方式</h3>
            <ul class="sitemap-key-list" role="list">
                <li>
                    <span class="sitemap-key-desc">Windows IE/Edge、Chrome：</span>
                    <span class="sitemap-key-combo"><kbd>Alt</kbd> + <kbd>快速鍵</kbd></span>
                </li>
                <li>
                    <span class="sitemap-key-desc">Windows Firefox：</span>
                    <span class="sitemap-key-combo"><kbd>Shift</kbd> + <kbd>Alt</kbd> + <kbd>快速鍵</kbd></span>
                </li>
                <li>
                    <span class="sitemap-key-desc">macOS Safari / Firefox：</span>
                    <span class="sitemap-key-combo"><kbd>Control</kbd> + <kbd>Option</kbd> + <kbd>快速鍵</kbd></span>
                </li>
                <li>
                    <span class="sitemap-key-desc">macOS Chrome：</span>
                    <span class="sitemap-key-combo"><kbd>Control</kbd> + <kbd>Option</kbd> + <kbd>快速鍵</kbd></span>
                </li>
            </ul>
        </div>
    </div>
</div>

<{* ===== 輪播圖操作說明（無障礙鍵盤操作）===== *}>
<div class="carousel-guide">
    <h3 class="carousel-guide__title">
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
</div>

<{if $menu_var|default:false}>
    <div class="sitemap-section">
        <h3 class="sitemap-section-title">
            <i class="fa fa-compass" aria-hidden="true"></i> 導覽列
        </h3>
        <nav aria-label="站台導覽列連結">
            <ul class="sitemap-nav-list">
                <{foreach from=$menu_var key=k item=menu}>
                    <li><a href="<{$menu.url|escape}>" title="點此可連至「<{$menu.title|escape}>」"><{$menu.title|escape}></a></li>
                <{/foreach}>
            </ul>
        </nav>
    </div>
<{/if}>

<div class="sitemap-section">
    <h3 class="sitemap-section-title">
        <i class="fa fa-sitemap" aria-hidden="true"></i> 內容模組頁面
    </h3>
    <{if $all_content|default:false}>
        <{assign var="i" value=0}>
        <nav aria-label="網站導覽目錄">
            <ul class="sitemap-list">
                <{foreach from=$all_content item=map}>
                    <{assign var="i" value=$i+1}>
                    <{assign var="j" value=0}>
                    <li class="sitemap-category">
                        <h4 id="sitemap-section-<{$i|default:''}>" class="sitemap-heading">
                            <span class="sitemap-heading-num"><{$i|default:''}></span>
                            <span><{$map.name|escape}></span>
                        </h4>
                        <{if $map.item|default:false}>
                            <ul class="sitemap-items" aria-labelledby="sitemap-section-<{$i|default:''}>">
                                <{foreach from=$map.item item=sub}>
                                    <{if $sub.name|default:false}>
                                        <{assign var="j" value=$j+1}>
                                        <li class="sitemap-item">
                                            <span class="sitemap-item-badge"><{$i|default:''}>-<{$j|default:''}></span>
                                            <a href="<{$xoops_url}>/modules/<{$map.dirname|escape}>/<{$sub.url}>" title="點此可連至「<{$sub.name}>」頁面">
                                                <{$sub.name}>
                                                <{if $sub.description|default:false}>
                                                    <span class="sitemap-description">： <{$sub.description}></span>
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
    <{else}>
        <{if $smarty.session.tad_sitemap_adm|default:false}>
            <div class="sitemap-empty">
                <a href="<{$xoops_url}>/modules/tad_sitemap/admin/main.php" class="btn btn-primary"><i class="fa fa-square-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}></a>
            </div>
        <{/if}>
    <{/if}>
</div>
