<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("webauthn-login-title")}
    <#elseif section = "form">
        <@parts.frame title=msg("webauthn-login-title")>
            <form id="webauth" action="${url.loginAction}" method="post">
                <input type="hidden" id="clientDataJSON" name="clientDataJSON"/>
                <input type="hidden" id="authenticatorData" name="authenticatorData"/>
                <input type="hidden" id="signature" name="signature"/>
                <input type="hidden" id="credentialId" name="credentialId"/>
                <input type="hidden" id="userHandle" name="userHandle"/>
                <input type="hidden" id="error" name="error"/>
            </form>
            <@parts.authenticatorList titleKey="webauthn-available-authenticators" createdKey="webauthn-createdAt-label"/>
            <div class="sandori-action-stack">
                <input id="authenticateWebAuthnButton" type="button" autofocus="autofocus" value="${msg("webauthn-doAuthenticate")}" class="sandori-btn">
            </div>
    <script type="module">
        <#outputformat "JavaScript">
        import { authenticateByWebAuthn } from "${url.resourcesPath}/js/webauthnAuthenticate.js";
        const authButton = document.getElementById('authenticateWebAuthnButton');
        authButton.addEventListener("click", function() {
            const input = {
                isUserIdentified : ${isUserIdentified},
                challenge : ${challenge?c},
                userVerification : ${userVerification?c},
                rpId : ${rpId?c},
                createTimeout : ${createTimeout?c},
                errmsg : ${msg("webauthn-unsupported-browser-text")?c}
            };
            authenticateByWebAuthn(input);
        }, { once: true });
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
