<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("deleteCredentialTitle", credentialLabel)}
    <#elseif section = "form">
        <@parts.frame title=msg("deleteCredentialTitle", credentialLabel) showMessage=false>
            <p class="sandori-action-subtitle">${msg("deleteCredentialMessage", credentialLabel)}</p>
            <form class="sandori-form" action="${url.loginAction}" method="post">
                <input class="sandori-btn sandori-btn-danger" name="accept" id="kc-accept" type="submit" value="${msg("doConfirmDelete")}">
                <input class="sandori-btn sandori-btn-secondary" name="cancel-aia" value="${msg("doCancel")}" id="kc-decline" type="submit">
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
