<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("doLogIn")}
    <#elseif section = "form">
        <@parts.frame title=msg("doLogIn") showMessage=!messagesPerField.existsError('totp')>
            <form id="kc-otp-reset-form" class="sandori-form" action="${url.loginAction}" method="post">
                <p id="kc-otp-reset-form-description" class="sandori-input-message">${msg("otp-reset-description")}</p>
                <#list configuredOtpCredentials.userOtpCredentials as otpCredential>
                    <label for="kc-otp-credential-${otpCredential?index}" class="sandori-info-card" tabindex="${otpCredential?index}">
                        <input id="kc-otp-credential-${otpCredential?index}" type="radio" name="selectedCredentialId" value="${otpCredential.id}" <#if otpCredential.id == configuredOtpCredentials.selectedCredentialId>checked="checked"</#if>>
                        ${otpCredential.userLabel}
                    </label>
                </#list>
                <input id="kc-otp-reset-form-submit" class="sandori-btn" type="submit" value="${msg("doSubmit")}">
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
