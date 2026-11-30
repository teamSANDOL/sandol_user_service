<#-- 로그인 테마 공통 조각: 언어 전환, 앱 아이콘, 뒤로가기 -->
<#macro localeSwitch>
    <#if realm.internationalizationEnabled && locale?? && locale.supported?? && locale.supported?size gt 1>
        <nav class="sandori-locale-switcher" aria-label="${msg("languageSelector")}">
            <#list locale.supported as l>
                <a class="sandori-locale-option<#if l.languageTag == locale.currentLanguageTag> is-active</#if>" href="${l.url}" lang="${l.languageTag}" hreflang="${l.languageTag}"<#if l.languageTag == locale.currentLanguageTag> aria-current="true"</#if>>${l.languageTag?upper_case}</a>
            </#list>
        </nav>
    </#if>
</#macro>

<#macro appIcon small=false>
    <img class="sandori-app-icon<#if small> is-small</#if>" src="${url.resourcesPath}/img/handol-icon.svg" alt="${msg("serviceLogo")}">
</#macro>

<#macro backArrow>
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false"><path d="M22 12H3"/><path d="M11 4L3 12l8 8"/></svg>
</#macro>

<#-- 계정 작업 화면 공통 틀. AIA 의 warning 메시지는 base template.ftl 처럼 숨긴다. -->
<#macro frame title showMessage=true>
    <div class="sandori-auth-container sandori-centered">
        <@actionTop/>
        <div class="sandori-body">
            <@appIcon small=true/>
            <h1 class="sandori-action-title">${title}</h1>
            <#if showMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
                <div class="sandori-message sandori-message-${message.type}" role="alert">${kcSanitize(message.summary)?no_esc}</div>
            </#if>
            <#nested>
        </div>
    </div>
</#macro>

<#-- webauthn/passkey 로그인의 등록 기기 목록(id 는 base 와 같다) -->
<#macro authenticatorList titleKey createdKey>
    <#if authenticators??>
        <form id="authn_select">
            <#list authenticators.authenticators as authenticator>
                <input type="hidden" name="authn_use_chk" value="${authenticator.credentialId}"/>
            </#list>
        </form>
        <#if shouldDisplayAuthenticators?? && shouldDisplayAuthenticators>
            <#if authenticators.authenticators?size gt 1>
                <p class="sandori-action-subtitle">${msg(titleKey)}</p>
            </#if>
            <#list authenticators.authenticators as authenticator>
                <div id="kc-webauthn-authenticator-item-${authenticator?index}" class="sandori-info-card">
                    <div id="kc-webauthn-authenticator-label-${authenticator?index}"><strong>${authenticator.label}</strong></div>
                    <#if authenticator.transports?? && authenticator.transports.displayNameProperties?has_content>
                        <div id="kc-webauthn-authenticator-transport-${authenticator?index}">
                            <#list authenticator.transports.displayNameProperties as nameProperty>
                                <span>${msg(nameProperty)}</span><#if nameProperty?has_next><span>, </span></#if>
                            </#list>
                        </div>
                    </#if>
                    <div>
                        <span id="kc-webauthn-authenticator-createdlabel-${authenticator?index}">${msg(createdKey)}</span>
                        <span id="kc-webauthn-authenticator-created-${authenticator?index}">${authenticator.createdAt}</span>
                    </div>
                </div>
            </#list>
        </#if>
    </#if>
</#macro>

<#-- 상태/비밀번호 화면 공통 머리: 언어 전환 + 아이콘 -->
<#macro actionTop>
    <div class="sandori-topbar">
        <div class="sandori-topbar-end"><@localeSwitch/></div>
    </div>
</#macro>
