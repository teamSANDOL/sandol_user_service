<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<#import "idp-review.ftl" as review>
<#assign pageTitle = review.hasInput?then(msg("loginIdpReviewProfileTitle"), msg("termsPageTitle"))>
<#-- base 테마 대체: 소셜 첫 로그인(Review Profile)에서 만 14세 확인과 필수 동의 3개(자기신고, 브라우저 required)를 받는다. -->
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${pageTitle}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <div class="sandori-logo-container sandori-logo-small">
                <img src="${url.resourcesPath}/img/logo1.png" alt="${msg("serviceLogo")}">
            </div>
            <header class="sandori-header">
                <h1 class="sandori-action-title">${pageTitle}</h1>
            </header>
            <#if message?has_content>
                <div class="sandori-message sandori-message-${message.type}" role="alert">
                    <span>${kcSanitize(message.summary)?no_esc}</span>
                </div>
            </#if>
            <form id="kc-idp-review-profile-form" class="sandori-form" action="${url.loginAction}" method="post">
                <@review.only attributes=review.shown><@userProfileCommons.userProfileFormFields/></@review.only>
                <@review.hiddenValues/>
                <#if review.editable?has_content>
                    <details class="sandori-edit-fields">
                        <summary class="sandori-input-message">${msg("editAccountFields")}</summary>
                        <@review.only attributes=review.editable><@userProfileCommons.userProfileFormFields/></@review.only>
                    </details>
                </#if>
                <#-- 만 14세·필수 동의 3개는 name 이 없는 자기신고. 브라우저 required 로만 막는다(form 에 novalidate 금지). -->
                <label class="sandori-check-row sandori-terms-row" for="ageConfirm">
                    <input id="ageConfirm" type="checkbox" required>
                    <span class="sandori-checkmark" aria-hidden="true"></span>
                    <span>${msg("ageRequired")} <span class="sandori-required" aria-hidden="true">*</span></span>
                </label>
                <label class="sandori-check-row sandori-terms-row" for="consentTerms">
                    <input id="consentTerms" type="checkbox" required>
                    <span class="sandori-checkmark" aria-hidden="true"></span>
                    <span>${msg("termsRequired")} <span class="sandori-required" aria-hidden="true">*</span></span>
                </label>
                <p class="sandori-input-message"><a href="${properties.termsUrl}" target="_blank" rel="noopener noreferrer">${msg("termsViewLabel")}</a></p>
                <label class="sandori-check-row sandori-terms-row" for="consentPrivacy">
                    <input id="consentPrivacy" type="checkbox" required>
                    <span class="sandori-checkmark" aria-hidden="true"></span>
                    <span>${msg("privacyUseRequired")} <span class="sandori-required" aria-hidden="true">*</span></span>
                </label>
                <div class="sandori-terms-text" id="privacy-notice">
                    ${msg("kindRequired")} · ${msg("tableItems")}: ${msg("privReqItems")}<br>
                    ${msg("kindRequired")} · ${msg("tablePurpose")}: ${msg("privReqPurpose")}<br>
                    ${msg("kindRequired")} · ${msg("tablePeriod")}: ${msg("privPeriod")}<br><br>
                    ${msg("kindOptional")} · ${msg("tableItems")}: ${msg("privOptItems")}<br>
                    ${msg("kindOptional")} · ${msg("tablePurpose")}: ${msg("privOptPurpose")}<br>
                    ${msg("kindOptional")} · ${msg("tablePeriod")}: ${msg("privPeriod")}
                </div>
                <p class="sandori-input-message" id="privacy-refusal">${msg("privNote")}</p>
                <p class="sandori-input-message"><a href="${properties.privacyPolicyUrl}" target="_blank" rel="noopener noreferrer">${msg("privacyPolicyLink")}</a></p>
                <label class="sandori-check-row sandori-terms-row" for="consentOverseas">
                    <input id="consentOverseas" type="checkbox" required>
                    <span class="sandori-checkmark" aria-hidden="true"></span>
                    <span>${msg("overseasRequired")} <span class="sandori-required" aria-hidden="true">*</span></span>
                </label>
                <p class="sandori-input-message"><a href="${properties.overseasTransferUrl}" target="_blank" rel="noopener noreferrer">${msg("overseasViewLabel")}</a></p>
                <button class="sandori-btn sandori-btn-login" type="submit">${review.hasInput?then(msg("doSubmit"), msg("termsAcceptButton"))}</button>
            </form>
        </div>
    </#if>
</@layout.registrationLayout>
