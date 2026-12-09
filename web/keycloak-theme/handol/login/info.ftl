<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<#-- 이메일 인증 확인 화면 판별(locale 무관). 26.8.1 상류에서 actionUri를 넘기는 info 화면 중
     VerifyEmailActionTokenHandler만 messageHeader와 setUser(→authenticatorConfigured)를 함께 둔다.
     IdpVerifyAccountLink·InviteOrg는 user 없음, ExecuteActions는 requiredActions 있음, CredentialOffer는 messageHeader 없음. -->
<#assign isEmailConfirm = actionUri?? && messageHeader?? && authenticatorConfigured?? && !requiredActions??>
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
