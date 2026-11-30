<#outputformat "plainText">
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as a>${msg("requiredAction.${a}")}<#sep>, </#sep></#items></#list></#if></#assign>
</#outputformat>
<#import "template.ftl" as layout>
<@layout.emailLayout>
<h1 style="margin:0 0 16px;font-size:20px;font-weight:800;text-align:center;">${msg("hd.executeActions.title")}</h1>
<p style="margin:0 0 20px;font-size:14px;line-height:1.7;text-align:center;">${msg("hd.executeActions.body", requiredActionsText, linkExpirationFormatter(linkExpiration))}</p>
<a href="${link}" style="display:block;padding:15px;border-radius:12px;background:#3882D3;color:#FFFFFF;font-size:15px;font-weight:700;text-align:center;text-decoration:none;">${msg("hd.executeActions.button")}</a>
<p style="margin:20px 0 0;font-size:12px;line-height:1.6;color:#808080;text-align:center;word-break:break-all;">${msg("hdExpire", linkExpirationFormatter(linkExpiration))}</p>
<p style="margin:20px 0 0;font-size:12px;line-height:1.6;color:#808080;text-align:center;word-break:break-all;">${msg("hdPaste")}<br><a href="${link}" style="color:#3882D3;">${link}</a></p>
<p style="margin:20px 0 0;font-size:12px;line-height:1.6;color:#808080;text-align:center;word-break:break-all;">${msg("hdIgnore")}</p>
</@layout.emailLayout>
