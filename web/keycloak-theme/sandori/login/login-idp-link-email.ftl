<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("emailLinkIdpTitle", idpDisplayName)}
    <#elseif section = "form">
        <div class="sandori-auth-container sandori-centered">
            <#if realm.internationalizationEnabled && locale?? && locale.supported?? && locale.supported?size gt 1>
                <nav class="sandori-locale-switcher" aria-label="${msg("languageSelector")}">
                    <#list locale.supported as l>
                        <a class="sandori-locale-option<#if l.languageTag == locale.currentLanguageTag> is-active</#if>" href="${l.url}" lang="${l.languageTag}" hreflang="${l.languageTag}">
                            ${l.languageTag?upper_case}
                        </a>
                    </#list>
                </nav>
            </#if>

            <div class="sandori-logo-container sandori-logo-small">
                <img src="${url.resourcesPath}/img/logo1.png" alt="${msg("serviceLogo")}">
            </div>

            <header class="sandori-header">
                <h1 class="sandori-action-title">${msg("emailLinkIdpTitle", idpDisplayName)}</h1>
            </header>

            <#if message?has_content>
                <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
            </#if>
            <p id="instruction1" class="sandori-action-subtitle">${msg("emailLinkIdp1", idpDisplayName, brokerContext.username)}</p>
            <div class="sandori-action-stack">
                <p id="instruction3" class="sandori-action-subtitle">${msg("emailLinkIdp4")}</p>
                <a class="sandori-btn sandori-btn-login" href="${url.loginAction}">${msg("emailLinkIdp5")}</a>
                <p id="instruction2" class="sandori-action-subtitle">${msg("emailLinkIdp2")}</p>
                <a class="sandori-link" href="${url.loginAction}">${msg("emailLinkIdp3")}</a>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
