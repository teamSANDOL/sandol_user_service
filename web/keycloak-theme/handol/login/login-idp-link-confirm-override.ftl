<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("confirmOverrideIdpTitle")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <h1 class="sandori-action-title">${msg("confirmOverrideIdpTitle")}</h1>
                <#if message?has_content>
                    <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
                </#if>
                <form id="kc-register-form" class="sandori-form" action="${url.loginAction}" method="post">
                    <button type="submit" class="sandori-btn" name="submitAction" id="confirmOverride" value="confirmOverride">${msg("confirmOverrideIdpContinue", idpDisplayName)}</button>
                </form>
                <div class="sandori-action-stack">
                    <a id="loginRestartLink" class="sandori-text-link" href="${url.loginRestartFlowUrl}">${msg("restartLogin")}</a>
                </div>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
