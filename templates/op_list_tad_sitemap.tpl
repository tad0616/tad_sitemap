<header class="sitemap-admin-header">
    <div>
        <h2 class="sitemap-admin-title"><{$smarty.const._MI_TADSITEMA_NAME}></h2>
        <p class="sitemap-admin-desc"><{$smarty.const._MA_TADSITEMAP_ADMIN_DESC}></p>
    </div>

    <{if $smarty.session.tad_sitemap_adm|default:false && $all_content|default:false}>
        <div class="sitemap-admin-actions">
            <form action="main.php" method="post" class="d-inline">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="auto_sitemap">
                <button type="submit" class="btn btn-outline-primary">
                    <i class="fa fa-magnifying-glass" aria-hidden="true"></i>
                    <{$smarty.const._MA_TADSITEMAP_AUTO_IMPORT}>
                </button>
            </form>
            <form action="main.php" method="post" class="d-inline">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="auto_sitemap">
                <input type="hidden" name="mode" value="clear">
                <button type="submit" class="btn btn-primary">
                    <i class="fa fa-arrows-rotate" aria-hidden="true"></i>
                    <{$smarty.const._MA_TADSITEMAP_CLEAR_IMPORT}>
                </button>
            </form>
        </div>
    <{/if}>
</header>

<{if ($has_tad_themes_menu|default:false && (!$nav_menuid|default:0 || ($nav_status|default:0) != 1)) || $check_notices|default:false}>
    <div class="sitemap-notice-panel">
        <h3 class="sitemap-notice-title" id="sitemap-check-heading">
            <i class="fa fa-circle-info" aria-hidden="true"></i>
            <{$smarty.const._MA_TADSITEMAP_SETTING_CHECK}>
        </h3>
        <ul class="sitemap-notice-list">
            <{if $has_tad_themes_menu|default:false}>
                <{if !$nav_menuid|default:0}>
                    <li>
                        <{$smarty.const._MA_TADSITEMAP_NAV_LINK_TEXT}>
                        <form action="main.php" method="post" class="d-inline ms-2">
                            <{$token_form|default:''}>
                            <input type="hidden" name="op" value="add2nav">
                            <button type="submit" class="btn btn-primary"><{$smarty.const._MA_TADSITEMAP_NAV_LINK_BTN}></button>
                        </form>
                    </li>
                <{elseif ($nav_status|default:0) != 1}>
                    <li>
                        <{$smarty.const._MA_TADSITEMAP_LINK_ENABLE_TEXT}>
                        <form action="main.php" method="post" class="d-inline ms-2">
                            <{$token_form|default:''}>
                            <input type="hidden" name="op" value="enable4nav">
                            <input type="hidden" name="menuid" value="<{$nav_menuid|default:0}>">
                            <button type="submit" class="btn btn-primary"><{$smarty.const._MA_TADSITEMAP_LINK_ENABLE_BTN}></button>
                        </form>
                    </li>
                <{/if}>
            <{/if}>
            <{foreach from=$check_notices|default:[] item=notice}>
                <li><{$notice}></li>
            <{/foreach}>
        </ul>
    </div>
<{/if}>

<{if $all_content|default:false}>
    <div id="tad_sitemap_save_msg" role="status" aria-live="polite"></div>

    <div class="sitemap-filter-bar">
        <div class="sitemap-filter-group">
            <label for="sitemap-filter-input" class="visually-hidden"><{$smarty.const._MA_TADSITEMAP_FILTER_LABEL}></label>
            <input type="search" id="sitemap-filter-input" class="form-control sitemap-filter-input" placeholder="<{$smarty.const._MA_TADSITEMAP_FILTER_PLACEHOLDER}>" autocomplete="off">
            <button type="button" id="sitemap-filter-clear" class="btn btn-outline-dark" hidden>
                <i class="fa fa-xmark" aria-hidden="true"></i>
                <{$smarty.const._MA_TADSITEMAP_FILTER_CLEAR}>
            </button>
        </div>
        <span class="sitemap-summary-badge" id="sitemap-summary-badge">
            <i class="fa fa-sitemap" aria-hidden="true"></i>
            <{$summary_count_text|default:''}>
        </span>
    </div>

    <{assign var="i" value=0}>
    <form action="main.php" method="post">
        <{$token_form|default:''}>
        <div class="sitemap-table-wrapper" tabindex="0" role="region" aria-labelledby="sitemap-table-caption">
            <table class="table sitemap-admin-table">
                <caption id="sitemap-table-caption" class="visually-hidden"><{$smarty.const._MI_TADSITEMA_NAME}></caption>
                <thead>
                    <tr>
                        <th scope="col" class="sitemap-mod-cell"><{$smarty.const._MA_TADSITEMAP_MODULE_NAME}></th>
                        <th scope="col"><{$smarty.const._MA_TADSITEMAP_ITEM_CONFIG}></th>
                    </tr>
                </thead>
                <tbody id="sitemap-admin-tbody">
                <{foreach from=$all_content item=map}>
                    <{assign var="i" value=$i+1}>
                    <tr data-sitemap-row="1">
                        <th scope="row" class="sitemap-mod-cell">
                            <div class="sitemap-mod-meta">
                                <span class="sitemap-mod-title">
                                    <span class="sitemap-mod-index"><{$i|default:''}></span>
                                    <span><{$map.name|escape}></span>
                                </span>
                                <span class="sitemap-mod-count"><{$map.item_count_label|default:''}></span>
                            </div>
                        </th>
                        <td>
                            <{if $map.item|default:false}>
                                <div class="sitemap-subitems">
                                    <{foreach from=$map.item item=sub}>
                                        <div class="sitemap-subitem-row">
                                            <div>
                                                <input type="text" name="name[<{$sub.mid}>][<{$sub.sort}>]" value="<{$sub.name}>" class="form-control" placeholder="<{$smarty.const._MA_TADSITEMAP_CLEAN}>" aria-label="<{$map.name|escape}> <{$sub.url}> <{$smarty.const._MA_TADSITEMAP_NAME}>">
                                            </div>
                                            <div>
                                                <input type="text" name="description[<{$sub.mid}>][<{$sub.sort}>]" value="<{$sub.description}>" class="form-control" placeholder="<{$smarty.const._MA_TADSITEMAP_INPUT_DESC}>" aria-label="<{$map.name|escape}> <{$sub.url}> <{$smarty.const._MA_TADSITEMAP_DESCRIPTION}>">
                                            </div>
                                            <div>
                                                <span class="sitemap-subitem-url"><{$sub.url}></span>
                                            </div>
                                        </div>
                                    <{/foreach}>
                                </div>
                            <{else}>
                                <span class="sitemap-no-items"><{$smarty.const._MA_TADSITEMAP_NO_ITEMS}></span>
                            <{/if}>
                        </td>
                    </tr>
                <{/foreach}>
                </tbody>
            </table>
        </div>

        <div id="sitemap-no-match" class="sitemap-no-match" hidden>
            <{$smarty.const._MA_TADSITEMAP_NO_MATCH}>
        </div>

        <div class="sitemap-save-bar">
            <input type="hidden" name="op" value="update_tad_sitemap">
            <button type="submit" class="btn btn-primary">
                <i class="fa fa-floppy-disk" aria-hidden="true"></i>
                <{$smarty.const._TAD_SAVE}>
            </button>
        </div>
    </form>

    <{$bar|default:''}>

    <{literal}>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var input = document.getElementById('sitemap-filter-input');
            var clearBtn = document.getElementById('sitemap-filter-clear');
            var tbody = document.getElementById('sitemap-admin-tbody');
            var noMatch = document.getElementById('sitemap-no-match');
            if (!input || !tbody) {
                return;
            }
            var rows = Array.prototype.slice.call(tbody.querySelectorAll('tr[data-sitemap-row]'));

            function applyFilter() {
                var q = input.value.trim().toLowerCase();
                if (clearBtn) {
                    clearBtn.hidden = q === '';
                }
                var visibleCount = 0;
                rows.forEach(function (row) {
                    if (q === '') {
                        row.hidden = false;
                        visibleCount++;
                        return;
                    }
                    var text = row.textContent.toLowerCase();
                    var matched = text.indexOf(q) !== -1;
                    if (!matched) {
                        var inputs = row.querySelectorAll('input[type="text"]');
                        for (var k = 0; k < inputs.length; k++) {
                            if (inputs[k].value.toLowerCase().indexOf(q) !== -1) {
                                matched = true;
                                break;
                            }
                        }
                    }
                    row.hidden = !matched;
                    if (matched) {
                        visibleCount++;
                    }
                });
                if (noMatch) {
                    noMatch.hidden = visibleCount > 0;
                }
            }

            input.addEventListener('input', applyFilter);
            if (clearBtn) {
                clearBtn.addEventListener('click', function () {
                    input.value = '';
                    applyFilter();
                    input.focus();
                });
            }
        });
    </script>
    <{/literal}>
<{else}>
    <{if $smarty.session.tad_sitemap_adm|default:false}>
        <div class="sitemap-empty-state">
            <p><{$smarty.const._MA_TADSITEMAP_EMPTY_HINT}></p>
            <div class="sitemap-empty-actions">
                <form action="main.php" method="post" class="d-inline">
                    <{$token_form|default:''}>
                    <input type="hidden" name="op" value="auto_sitemap">
                    <button type="submit" class="btn btn-outline-primary">
                        <i class="fa fa-magnifying-glass" aria-hidden="true"></i>
                        <{$smarty.const._MA_TADSITEMAP_AUTO_IMPORT}>
                    </button>
                </form>
                <form action="main.php" method="post" class="d-inline">
                    <{$token_form|default:''}>
                    <input type="hidden" name="op" value="auto_sitemap">
                    <input type="hidden" name="mode" value="clear">
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-arrows-rotate" aria-hidden="true"></i>
                        <{$smarty.const._MA_TADSITEMAP_CLEAR_IMPORT}>
                    </button>
                </form>
            </div>
        </div>
    <{/if}>
<{/if}>
