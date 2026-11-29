<#import "template.ftl" as layout>
<#import "app-frame.ftl" as app>
<#import "register-fields.ftl" as fields>
<#import "consents.ftl" as consent>
<#import "idp-review.ftl" as review>
<#assign pageTitle = review.hasInput?then(msg("profileTitle"), msg("termsPageTitle"))>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${pageTitle}
    <#elseif section = "form">
        <@app.frame title=pageTitle subtitle=review.hasInput?then(msg("profileSubtitle"), "")>
            <form id="kc-idp-review-profile-form" class="sandori-form" action="${url.loginAction}" method="post">
                <@review.only attributes=review.shown><@fields.attributeFields step='all'/></@review.only>
                <@review.hiddenValues/>
                <#if review.editable?has_content>
                    <details class="sandori-edit-fields">
                        <summary class="sandori-input-message">${msg("editAccountFields")}</summary>
                        <@review.only attributes=review.editable><@fields.attributeFields step='all'/></@review.only>
                    </details>
                </#if>
                <#-- 만 14세·필수 동의 3개는 name 이 없는 자기신고. 브라우저 required 가 동작해야 하므로 form 에 novalidate 를 두지 않는다. -->
                <@consent.list/>
                <button class="sandori-btn" type="submit">${review.hasInput?then(msg("saveButton"), msg("termsAcceptButton"))}</button>
                <#if isAppInitiatedAction??>
                    <button class="sandori-btn sandori-btn-secondary" type="submit" name="cancel-aia" value="true" formnovalidate>${msg("doLater")}</button>
                </#if>
            </form>
            <@consent.privacySheet/>
        </@app.frame>
    </#if>
</@layout.registrationLayout>
