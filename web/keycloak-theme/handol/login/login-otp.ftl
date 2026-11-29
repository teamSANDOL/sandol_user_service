<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("doLogIn")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <h1 class="sandori-action-title">${msg("doLogIn")}</h1>
                <#if message?has_content && !messagesPerField.existsError('totp')>
                    <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
                </#if>
                <form id="kc-otp-login-form" class="sandori-form" action="${url.loginAction}" method="post" onsubmit="login.disabled = true; return true;">
                    <#if otpLogin.userOtpCredentials?size gt 1>
                        <#list otpLogin.userOtpCredentials as credential>
                            <label class="sandori-input-message"><input type="radio" name="selectedCredentialId" value="${credential.id}"<#if credential.id == otpLogin.selectedCredentialId> checked</#if>> ${credential.userLabel}</label>
                        </#list>
                    </#if>
                    <label class="sandori-input-message" for="otp">${msg("loginOtpOneTime")}</label>
                    <input id="otp" name="otp" class="sandori-input" type="text" autocomplete="one-time-code" dir="ltr" autofocus aria-invalid="<#if messagesPerField.existsError('totp')>true<#else>false</#if>">
                    <#if messagesPerField.existsError('totp')>
                        <p id="input-error-otp-code" class="sandori-input-message" aria-live="polite">${kcSanitize(messagesPerField.get('totp'))?no_esc}</p>
                    </#if>
                    <button type="submit" class="sandori-btn" name="login" id="kc-login">${msg("doLogIn")}</button>
                </form>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
