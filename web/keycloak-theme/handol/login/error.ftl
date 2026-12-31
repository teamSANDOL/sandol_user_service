<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("errorTitle")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <#-- handol-restart.js 가 이 표시가 있을 때만 로그인을 다시 시작한다. 다른 오류 화면은 그대로다.
                     다시 시작하는 동안에는 CSS 가 표시 뒤의 오류 내용을 숨기고 안내만 보여 주므로, 표시와 안내는 오류 내용보다 앞에 둔다. -->
                <#if message?has_content && message.summary == msg("cookieNotFoundMessage")>
                    <span id="kc-cookie-not-found" hidden></span>
                    <h1 class="sandori-action-title sandori-restart-notice" hidden>${msg("restartingLogin")}</h1>
                </#if>
                <div class="sandori-status-icon sandori-status-error" aria-hidden="true">!</div>
                <h1 class="sandori-action-title">${msg("errorHeading")}</h1>
                <p class="sandori-action-subtitle"><#if message?has_content>${kcSanitize(message.summary)?no_esc}<#else>${msg("errorDefaultMessage")}</#if></p>

                <div class="sandori-action-stack">
                    <#if client?? && client.baseUrl?has_content>
                        <a class="sandori-btn" href="${client.baseUrl}">${msg("backToService")}</a>
                    </#if>
                    <#if !skipLink??>
                        <#if client?? && client.clientId?? && client.clientId == "sandol-meal-web">
                            <a class="sandori-text-link" href="/meal-web/auth/login">${msg("retryLogin")}</a>
                        <#elseif client?? && client.baseUrl?has_content>
                            <a class="sandori-text-link" href="${client.baseUrl}">${msg("retryLogin")}</a>
                        <#else>
                            <a class="sandori-text-link" href="${url.loginUrl}">${msg("retryLogin")}</a>
                        </#if>
                    </#if>
                </div>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
