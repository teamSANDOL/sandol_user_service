<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("passkey-login-title")}
    <#elseif section = "form">
        <@parts.frame title=msg("passkey-login-title")>
            <form id="webauth" action="${url.loginAction}" method="post">
                <input type="hidden" id="clientDataJSON" name="clientDataJSON"/>
                <input type="hidden" id="authenticatorData" name="authenticatorData"/>
                <input type="hidden" id="signature" name="signature"/>
                <input type="hidden" id="credentialId" name="credentialId"/>
                <input type="hidden" id="userHandle" name="userHandle"/>
                <input type="hidden" id="error" name="error"/>
            </form>
            <@parts.authenticatorList titleKey="passkey-available-authenticators" createdKey="passkey-createdAt-label"/>
            <div id="kc-form">
                <div id="kc-form-wrapper">
                    <#if realm.password>
                        <form id="kc-form-login" class="sandori-form" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post" style="display:none">
                            <#if !usernameHidden??>
                                <div class="sandori-input-group">
                                    <label for="username">${msg("passkey-autofill-select")}</label>
                                    <input tabindex="1" id="username" aria-invalid="<#if messagesPerField.existsError('username')>true</#if>" class="sandori-input" name="username" value="${(login.username!'')}" autocomplete="username webauthn" type="text" autofocus dir="ltr"/>
                                    <#if messagesPerField.existsError('username')>
                                        <span id="input-error-username" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('username'))?no_esc}</span>
                                    </#if>
                                </div>
                            </#if>
                        </form>
                    </#if>
                    <div id="kc-form-passkey-button" class="sandori-action-stack" style="display:none">
                        <input id="authenticateWebAuthnButton" type="button" autofocus="autofocus" value="${msg("passkey-doAuthenticate")}" class="sandori-btn"/>
                    </div>
                </div>
            </div>
        <script type="module">
            <#outputformat "JavaScript">
            import { authenticateByWebAuthn } from "${url.resourcesPath}/js/webauthnAuthenticate.js";
            import { initAuthenticate } from "${url.resourcesPath}/js/passkeysConditionalAuth.js";

            const authButton = document.getElementById('authenticateWebAuthnButton');
            const input = {
                isUserIdentified : ${isUserIdentified},
                challenge : ${challenge?c},
                userVerification : ${userVerification?c},
                rpId : ${rpId?c},
                createTimeout : ${createTimeout?c},
                errmsg : ${msg("webauthn-unsupported-browser-text")?c}
            };
            authButton.addEventListener("click", () => {
                authenticateByWebAuthn(input);
            }, { once: true });

            const args = {
                isUserIdentified : ${isUserIdentified},
                challenge : ${challenge?c},
                userVerification : ${userVerification?c},
                rpId : ${rpId?c},
                createTimeout : ${createTimeout?c},
                errmsg : ${msg("passkey-unsupported-browser-text")?c}
            };

            document.addEventListener("DOMContentLoaded", (event) => initAuthenticate(args, (available) => {
                if (available) {
                    document.getElementById("kc-form-login").style.display = "block";
                } else {
                    document.getElementById("kc-form-passkey-button").style.display = 'block';
                }
            }));
            </#outputformat>
        </script>
            <#if realm.registrationAllowed && !registrationDisabled??>
                <div id="kc-registration" class="sandori-signup-section">
                    <span>${msg("noAccount")}</span> <a tabindex="6" href="${url.registrationUrl}">${msg("signUpLink")}</a>
                </div>
            </#if>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
