<#ftl output_format="plainText">
<#outputformat "plainText">
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as a>${msg("requiredAction.${a}")}<#sep>, </#sep></#items></#list></#if></#assign>
</#outputformat>
${msg("hd.executeActions.title")}

${msg("hd.executeActions.body", requiredActionsText, linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
