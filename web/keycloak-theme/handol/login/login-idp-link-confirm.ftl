<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("confirmLinkIdpTitle")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <h1 class="sandori-action-title">${msg("confirmLinkIdpTitle")}</h1>
                <#if message?has_content>
                    <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
                </#if>
                <form id="kc-register-form" class="sandori-form" action="${url.loginAction}" method="post">
                    <button type="submit" class="sandori-btn" name="submitAction" id="linkAccount" value="linkAccount">${msg("confirmLinkIdpContinue", idpDisplayName)}</button>
                    <#if !hideReviewButton?has_content>
                        <button type="submit" class="sandori-btn sandori-btn-secondary" name="submitAction" id="updateProfile" value="updateProfile">${msg("confirmLinkIdpReviewProfile")}</button>
                    </#if>
                </form>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
