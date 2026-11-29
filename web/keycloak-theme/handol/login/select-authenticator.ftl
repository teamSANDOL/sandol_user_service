<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("loginChooseAuthenticator")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <h1 class="sandori-action-title">${msg("loginChooseAuthenticator")}</h1>
                <#if message?has_content>
                    <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
                </#if>
                <form id="kc-select-credential-form" class="sandori-form" action="${url.loginAction}" method="post">
                    <#list auth.authenticationSelections as selection>
                        <button type="submit" class="sandori-btn sandori-btn-secondary" name="authenticationExecution" value="${selection.authExecId}">${msg(selection.displayName)}</button>
                        <p class="sandori-input-message">${msg(selection.helpText)}</p>
                    </#list>
                </form>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
