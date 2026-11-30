<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("doLogIn")}
    <#elseif section = "form">
        <@parts.frame title=msg("doLogIn") showMessage=!messagesPerField.existsError('password')>
            <div id="kc-form">
                <div id="kc-form-wrapper">
            <form id="kc-form-login" class="sandori-form" action="${url.loginAction}" method="post" onsubmit="login.disabled = true; return true;">
                        <div class="sandori-input-group">
                            <label for="password">${msg("password")}</label>
                            <div class="sandori-password" dir="ltr">
                                <input tabindex="2" id="password" class="sandori-input" name="password" type="password" autocomplete="on" autofocus aria-invalid="<#if messagesPerField.existsError('password')>true</#if>">
                                <button class="sandori-password-toggle" type="button" aria-label="${msg('showPassword')}" aria-controls="password" data-password-toggle data-icon-show="" data-icon-hide="" data-label-show="${msg('showPassword')}" data-label-hide="${msg('hidePassword')}"><i aria-hidden="true"></i></button>
                            </div>
                <#if messagesPerField.existsError('password')>
                    <span id="input-error-password" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('password'))?no_esc}</span>
                </#if>
                        </div>
                        <#if realm.resetPasswordAllowed>
                            <a tabindex="5" class="sandori-text-link" href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a>
                        </#if>
                        <input tabindex="4" class="sandori-btn" name="login" id="kc-login" type="submit" value="${msg("doLogIn")}">
            </form>
                </div>
            </div>
        <script type="module" src="${url.resourcesPath}/js/passwordVisibility.js"></script>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
