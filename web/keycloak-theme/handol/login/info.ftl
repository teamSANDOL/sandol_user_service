<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<#assign isEmailVerified = messageHeader?? && (messageHeader == msg("emailVerifiedMessageHeader") || messageHeader == msg("emailVerifiedAlreadyMessageHeader"))>
<#assign isEmailConfirm = messageHeader?? && messageHeader == msg("confirmEmailAddressVerificationHeader")>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        <#if messageHeader??>${kcSanitize(msg("${messageHeader}"))?no_esc}<#else>${msg("infoTitle")}</#if>
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <div class="sandori-status-icon sandori-status-success" aria-hidden="true">✓</div>
                <h1 class="sandori-action-title"><#if messageHeader??>${kcSanitize(msg("${messageHeader}"))?no_esc}<#else>${msg("infoTitle")}</#if></h1>
                <p class="sandori-action-subtitle"><#if message?has_content>${kcSanitize(message.summary)?no_esc}<#else>${msg("infoDefaultMessage")}</#if></p>

                <#if isEmailVerified>
                <div class="sandori-message sandori-message-info" role="status" data-handol-signal="email-verified">${msg("emailVerifiedOtherTab")}</div>
                </#if>

                <#if !skipLink??>
                <div class="sandori-action-stack">
                    <#if pageRedirectUri??>
                        <a class="sandori-btn" href="${pageRedirectUri}">${msg("continueAction")}</a>
                    <#elseif actionUri??>
                        <a class="sandori-btn" href="${actionUri}"><#if isEmailConfirm>${msg("confirmEmailVerifyButton")}<#else>${msg("continueAction")}</#if></a>
                    <#elseif client?? && client.baseUrl?has_content>
                        <a class="sandori-btn" href="${client.baseUrl}">${msg("backToService")}</a>
                    <#else>
                        <a class="sandori-btn" href="${url.loginUrl}">${msg("backToLogin")}</a>
                    </#if>
                </div>
                </#if>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
