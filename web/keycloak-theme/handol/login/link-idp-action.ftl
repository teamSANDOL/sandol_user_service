<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("linkIdpActionTitle", idpDisplayName)}
    <#elseif section = "form">
        <@parts.frame title=msg("linkIdpActionTitle", idpDisplayName) showMessage=false>
            <p class="sandori-action-subtitle">${msg("linkIdpActionMessage", idpDisplayName)}</p>
            <form class="sandori-form" action="${url.loginAction}" method="post">
                <input class="sandori-btn" name="continue" id="kc-continue" type="submit" value="${msg("doContinue")}">
                <input class="sandori-btn sandori-btn-secondary" name="cancel-aia" value="${msg("doCancel")}" id="kc-cancel" type="submit">
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
