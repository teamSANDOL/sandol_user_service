<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("webauthn-error-title")}
    <#elseif section = "form">
        <@parts.frame title=msg("webauthn-error-title")>
        <script type="text/javascript">
            <#outputformat "JavaScript">
            refreshPage = () => {
                document.getElementById('isSetRetry').value = 'retry';
                document.getElementById('executionValue').value = ${execution?c};
                document.getElementById('kc-error-credential-form').requestSubmit();
            }
            </#outputformat>
        </script>
            <form id="kc-error-credential-form" class="sandori-form" action="${url.loginAction}" method="post">
                <input type="hidden" id="executionValue" name="authenticationExecution"/>
                <input type="hidden" id="isSetRetry" name="isSetRetry"/>
            </form>
            <div class="sandori-action-stack">
                <input tabindex="4" onclick="refreshPage()" type="button" class="sandori-btn" name="try-again" id="kc-try-again" value="${msg("doTryAgain")}"/>
            </div>
            <#if isAppInitiatedAction??>
            <form id="kc-webauthn-settings-form" class="sandori-form" action="${url.loginAction}" method="post">
                <button type="submit" class="sandori-btn sandori-btn-secondary" id="cancelWebAuthnAIA" name="cancel-aia" value="true">${msg("doCancel")}</button>
            </form>
            </#if>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
