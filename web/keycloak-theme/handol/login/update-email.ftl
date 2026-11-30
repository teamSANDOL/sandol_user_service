<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<#import "register-fields.ftl" as fields>
<#import "password-commons.ftl" as passwordCommons>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("updateEmailTitle")}
    <#elseif section = "form">
        <@parts.frame title=msg("updateEmailTitle")>
            <form id="kc-update-email-form" class="sandori-form" action="${url.loginAction}" method="post" novalidate>
                <@fields.attributeFields step='all'/>
                <@passwordCommons.logoutOtherSessions/>
                <input class="sandori-btn" type="submit" value="${msg("doSubmit")}">
                <#if isAppInitiatedAction??>
                    <button class="sandori-btn sandori-btn-secondary" type="submit" name="cancel-aia" value="true" formnovalidate>${msg("doCancel")}</button>
                </#if>
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
