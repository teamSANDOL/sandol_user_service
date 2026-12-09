<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("emailVerifyTitle")}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <@parts.actionTop/>
            <div class="sandori-body">
                <@parts.appIcon small=true/>
                <div class="sandori-status-icon sandori-status-info" aria-hidden="true">i</div>
                <h1 class="sandori-action-title">${msg("emailVerifyTitle")}</h1>
                <p class="sandori-action-subtitle">${msg("emailVerifyInstruction1", user.email)}</p>
                <#if message?has_content>
                    <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
                </#if>

                <div class="sandori-message sandori-message-warning" id="kc-verify-not-yet" role="alert" hidden>${msg("emailVerifyNotYet")}</div>

                <div class="sandori-info-card">${msg("emailVerifyInfo")}</div>

                <div class="sandori-action-stack">
                    <#-- 재발송 없이 상태만 다시 확인한다: session_code를 뺀 required-action GET은 requiredActionChallenge로만 처리된다.
                         session_code가 붙으면 processAction으로 메일이 재발송되므로 절대 넣지 않는다. JS는 안내 플래그만 얹는다(handol-login.js). -->
                    <#assign recheckQuery = url.loginAction?keep_after("?")?split("&")?filter(p -> !p?starts_with("session_code="))?join("&")>
                    <a class="sandori-btn" id="kc-verify-recheck" href="${url.loginAction?keep_before("?")}?${recheckQuery}">${msg("emailVerifyContinue")}</a>
                    <form id="kc-verify-email-form" class="sandori-form" action="${url.loginAction}" method="post">
                        <button class="sandori-btn sandori-btn-secondary" type="submit">${msg("resendVerifyEmail")}</button>
                    </form>
                </div>

                <div class="sandori-footer-link-block">
                    <a href="${url.loginUrl}">${msg("backToLogin")}</a>
                </div>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
