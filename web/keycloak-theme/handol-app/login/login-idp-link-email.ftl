<#import "template.ftl" as layout>
<#import "app-frame.ftl" as app>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("emailLinkIdpTitle", idpDisplayName)}
    <#elseif section = "form">
        <@app.frame title=msg("emailLinkIdpTitle", idpDisplayName) showMessage=false>
            <#if message?has_content>
                <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
            </#if>
            <p id="instruction1" class="sandori-action-subtitle">${msg("emailLinkIdp1", idpDisplayName, brokerContext.username)}</p>
            <div class="sandori-action-stack">
                <p id="instruction3" class="sandori-action-subtitle">${msg("emailLinkIdp4")}</p>
                <a class="sandori-btn" href="${url.loginAction}">${msg("emailLinkIdp5")}</a>
                <p id="instruction2" class="sandori-action-subtitle">${msg("emailLinkIdp2")}</p>
                <a class="sandori-text-link" href="${url.loginAction}">${msg("emailLinkIdp3")}</a>
            </div>
        </@app.frame>
    </#if>
</@layout.registrationLayout>
