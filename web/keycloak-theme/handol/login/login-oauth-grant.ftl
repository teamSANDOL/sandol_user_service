<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("oauthGrantTitle", (client.name?has_content)?then(advancedMsg(client.name!""), client.clientId))}
    <#elseif section = "form">
        <@parts.frame title=msg("oauthGrantTitle", (client.name?has_content)?then(advancedMsg(client.name!""), client.clientId))>
            <#if client.attributes.logoUri??>
                <img class="sandori-client-logo" src="${client.attributes.logoUri}" alt="">
            </#if>
            <div id="kc-oauth" class="sandori-info-card">
                <p>${msg("oauthGrantRequest")}</p>
                <ul class="sandori-list">
                    <#if oauth.clientScopesRequested??>
                        <#list oauth.clientScopesRequested as clientScope>
                            <li><#if !clientScope.parameterizedScopeParameter??>${advancedMsg(clientScope.consentScreenText)}<#else>${advancedMsg(clientScope.consentScreenText)}: <b>${clientScope.parameterizedScopeParameter}</b></#if></li>
                        </#list>
                    </#if>
                </ul>
            </div>
            <#if client.attributes.policyUri?? || client.attributes.tosUri??>
                <p class="sandori-action-subtitle">
                    ${msg("oauthGrantInformation", (client.name?has_content)?then(advancedMsg(client.name!""), client.clientId))}
                    <#if client.attributes.tosUri??>
                        ${msg("oauthGrantReview")} <a href="${client.attributes.tosUri}" target="_blank">${msg("oauthGrantTos")}</a>
                    </#if>
                    <#if client.attributes.policyUri??>
                        ${msg("oauthGrantReview")} <a href="${client.attributes.policyUri}" target="_blank">${msg("oauthGrantPolicy")}</a>
                    </#if>
                </p>
            </#if>
            <form class="sandori-form" action="${url.oauthAction}" method="POST">
                <input type="hidden" name="code" value="${oauth.code}">
                <input class="sandori-btn" name="accept" id="kc-login" type="submit" value="${msg("doYes")}">
                <input class="sandori-btn sandori-btn-secondary" name="cancel" id="kc-cancel" type="submit" value="${msg("doNo")}">
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
