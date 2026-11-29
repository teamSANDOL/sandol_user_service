<#import "template.ftl" as layout>
<#import "app-frame.ftl" as app>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("confirmOverrideIdpTitle")}
    <#elseif section = "form">
        <@app.frame title=msg("confirmOverrideIdpTitle")>
            <form id="kc-register-form" class="sandori-form" action="${url.loginAction}" method="post">
                <button type="submit" class="sandori-btn" name="submitAction" id="confirmOverride" value="confirmOverride">${msg("confirmOverrideIdpContinue", idpDisplayName)}</button>
            </form>
            <div class="sandori-action-stack">
                <a id="loginRestartLink" class="sandori-text-link" href="${url.loginRestartFlowUrl}">${msg("restartLogin")}</a>
            </div>
        </@app.frame>
    </#if>
</@layout.registrationLayout>
