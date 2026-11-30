<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("logoutConfirmHeader")}
    <#elseif section = "form">
        <@parts.frame title=msg("logoutConfirmHeader")>
            <form class="sandori-form" action="${url.logoutConfirmAction}" onsubmit="confirmLogout.disabled = true; return true;" method="POST">
                <input type="hidden" name="session_code" value="${logoutConfirm.code}">
                <input tabindex="4" class="sandori-btn" name="confirmLogout" id="kc-logout" type="submit" value="${msg("doLogout")}">
            </form>
            <#if !logoutConfirm.skipLink && (client.baseUrl)?has_content>
                <div class="sandori-action-stack"><a class="sandori-text-link" href="${client.baseUrl}">${msg("backToApplication")}</a></div>
            </#if>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
