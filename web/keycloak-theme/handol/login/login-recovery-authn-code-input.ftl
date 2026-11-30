<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("auth-recovery-code-header")}
    <#elseif section = "form">
        <@parts.frame title=msg("auth-recovery-code-header") showMessage=!messagesPerField.existsError('recoveryCodeInput')>
            <form id="kc-recovery-code-login-form" class="sandori-form" action="${url.loginAction}" method="post" onsubmit="login.disabled = true; return true;">
                <div class="sandori-input-group">
                    <label for="recoveryCodeInput">${msg("auth-recovery-code-prompt", recoveryAuthnCodesInputBean.codeNumber?c)}</label>
                    <input tabindex="1" id="recoveryCodeInput" name="recoveryCodeInput" aria-invalid="<#if messagesPerField.existsError('recoveryCodeInput')>true</#if>" autocomplete="one-time-code" type="text" class="sandori-input" inputmode="text" autofocus dir="ltr">
                <#if messagesPerField.existsError('recoveryCodeInput')>
                    <span id="input-error" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('recoveryCodeInput'))?no_esc}</span>
                </#if>
                </div>
                <input class="sandori-btn" name="login" id="kc-login" type="submit" value="${msg("doLogIn")}">
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
