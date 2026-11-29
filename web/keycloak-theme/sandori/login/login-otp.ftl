<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("doLogIn")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <#if realm.internationalizationEnabled && locale?? && locale.supported?? && locale.supported?size gt 1>
                <nav class="sandori-locale-switcher" aria-label="${msg("languageSelector")}">
                    <#list locale.supported as l>
                        <a class="sandori-locale-option<#if l.languageTag == locale.currentLanguageTag> is-active</#if>" href="${l.url}" lang="${l.languageTag}" hreflang="${l.languageTag}">
                            ${l.languageTag?upper_case}
                        </a>
                    </#list>
                </nav>
            </#if>

            <div class="sandori-logo-container sandori-logo-small">
                <img src="${url.resourcesPath}/img/logo1.png" alt="${msg("serviceLogo")}">
            </div>

            <header class="sandori-header">
                <h1 class="sandori-action-title">${msg("doLogIn")}</h1>
            </header>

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
                <button type="submit" class="sandori-btn sandori-btn-login" name="login" id="kc-login">${msg("doLogIn")}</button>
            </form>
        </div>
    </#if>
</@layout.registrationLayout>
