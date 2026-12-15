<{$Breadcrumb|default:''}>
<{$toolbar|default:''}>
<div class="mod-tad-sitemap mod-tad-sitemap--front">
    <{include file="$xoops_rootpath/modules/tad_sitemap/templates/op_`$now_op`.tpl"}>
</div>

<{literal}>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        if (typeof bootstrap !== 'undefined' && bootstrap.Tooltip) {
            document.querySelectorAll('[data-bs-toggle="tooltip"]').forEach(function (el) {
                new bootstrap.Tooltip(el);
            });
        }
    });
</script>
<{/literal}>
