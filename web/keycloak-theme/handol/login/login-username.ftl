<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<#import "passkeys.ftl" as passkeys>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("loginAccountTitle")}
    <#elseif section = "form">
        <@parts.frame title=msg("loginAccountTitle") showMessage=!messagesPerField.existsError('username')>
            <div id="kc-form">
                <div id="kc-form-wrapper">
                    <#if realm.password>
            <form id="kc-form-login" class="sandori-form" action="${url.loginAction}" method="post" onsubmit="login.disabled = true; return true;">
                            <#if !usernameHidden??>
                                <div class="sandori-input-group">
                                    <label for="username"><#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if></label>
                                    <input tabindex="1" id="username" aria-invalid="<#if messagesPerField.existsError('username')>true</#if>" class="sandori-input" name="username" value="${(login.username!'')}" type="text" autofocus autocomplete="${(enableWebAuthnConditionalUI?has_content)?then('username webauthn', 'username')}" dir="ltr">
                                    <#if messagesPerField.existsError('username')>
                                        <span id="input-error-username" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('username'))?no_esc}</span>
                                    </#if>
                                </div>
                            </#if>
                            <#if realm.rememberMe && !usernameHidden??>
                                <label class="sandori-check-row" for="rememberMe">
                                    <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox"<#if login.rememberMe??> checked</#if>>
                                    <span class="sandori-checkmark" aria-hidden="true"></span>
                                    <span>${msg("rememberMe")}</span>
                                </label>
                            </#if>
                            <input tabindex="4" class="sandori-btn" name="login" id="kc-login" type="submit" value="${msg("doLogIn")}">
            </form>
                    </#if>
                </div>
            </div>
            <@passkeys.conditionalUIData />
            <#if realm.password && realm.registrationAllowed && !registrationDisabled??>
                <div id="kc-registration" class="sandori-signup-section">
                    <span>${msg("noAccount")}</span> <a tabindex="6" href="${url.registrationUrl}">${msg("signUpLink")}</a>
                </div>
            </#if>
            <#if realm.password && social?? && social.providers?has_content>
                <div id="kc-social-providers" class="sandori-action-stack">
                    <p class="sandori-input-message">${msg("identity-provider-login-label")}</p>
                    <#list social.providers as p>
                        <#if p.alias?lower_case == "google">
                            <a data-once-link id="social-${p.alias}" class="sandori-btn sandori-btn-secondary sandori-btn-google" href="${p.loginUrl}"><img src="${url.resourcesPath}/img/google-logo.svg" alt="">${msg("socialLoginGoogle")}</a>
                        <#else>
                            <a data-once-link id="social-${p.alias}" class="sandori-btn sandori-btn-secondary" href="${p.loginUrl}">${p.displayName!p.alias}</a>
                        </#if>
                    </#list>
                </div>
            </#if>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
