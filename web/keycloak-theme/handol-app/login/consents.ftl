<#-- 한돌이 앱 테마 동의 영역: 가입 폼(register.ftl)과 소셜 첫 가입(idp-review-user-profile.ftl)이 같이 쓴다. 약관 주소는 theme.properties. -->
<#macro list checked=false termsName="">
    <section class="sandori-consents" aria-labelledby="consents-title">
        <h2 id="consents-title" class="sandori-sr-only">${msg("termsTitle")}</h2>
        <label class="sandori-check-row sandori-consent-all" for="consent-all">
            <input id="consent-all" type="checkbox" data-consent-all>
            <span class="sandori-checkmark" aria-hidden="true"></span>
            <span>${msg("consentAll")}</span>
        </label>
        <div class="sandori-consent-item">
            <label class="sandori-check-row" for="consent-age">
                <input id="consent-age" type="checkbox" required data-consent<#if checked> checked</#if>>
                <span class="sandori-checkmark" aria-hidden="true"></span>
                <span>${msg("ageRequired")}</span>
            </label>
        </div>
        <div class="sandori-consent-item">
            <label class="sandori-check-row" for="consent-terms">
                <input id="consent-terms" type="checkbox" <#if termsName?has_content>name="${termsName}" value="true" </#if> required data-consent<#if checked> checked</#if>>
                <span class="sandori-checkmark" aria-hidden="true"></span>
                <span>${msg("termsRequired")}</span>
            </label>
            <a class="sandori-info-btn" href="${properties.termsUrl}" target="_blank" rel="noopener noreferrer" aria-label="${msg("termsViewLabel")}"><svg viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true" focusable="false"><circle cx="10" cy="10" r="8"/><path d="M10 9v4.5"/><circle cx="10" cy="6.2" r=".6" fill="currentColor"/></svg></a>
        </div>
        <div class="sandori-consent-item">
            <label class="sandori-check-row" for="consent-privacy">
                <input id="consent-privacy" type="checkbox" required data-consent<#if checked> checked</#if>>
                <span class="sandori-checkmark" aria-hidden="true"></span>
                <span>${msg("privacyRequired")}</span>
            </label>
            <button type="button" class="sandori-info-btn" data-sheet-open="sheet-privacy" aria-label="${msg("privacyViewLabel")}"><svg viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true" focusable="false"><circle cx="10" cy="10" r="8"/><path d="M10 9v4.5"/><circle cx="10" cy="6.2" r=".6" fill="currentColor"/></svg></button>
        </div>
        <div class="sandori-consent-item">
            <label class="sandori-check-row" for="consent-overseas">
                <input id="consent-overseas" type="checkbox" required data-consent<#if checked> checked</#if>>
                <span class="sandori-checkmark" aria-hidden="true"></span>
                <span>${msg("overseasRequired")}</span>
            </label>
            <a class="sandori-info-btn" href="${properties.overseasTransferUrl}" target="_blank" rel="noopener noreferrer" aria-label="${msg("overseasViewLabel")}"><svg viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true" focusable="false"><circle cx="10" cy="10" r="8"/><path d="M10 9v4.5"/><circle cx="10" cy="6.2" r=".6" fill="currentColor"/></svg></a>
        </div>
        <#-- 서버에는 가입 폼의 termsAccepted 하나만 간다(termsName 을 주면 이용약관 체크박스가 name 을 가짐). 나머지와 소셜 첫 가입 화면은 name 없이 required 만으로 막는 자기신고. JS 는 전체 동의·버튼 활성만 돕는다. -->
        <#if messagesPerField.existsError('termsAccepted')>
            <span class="sandori-field-error" role="alert">${kcSanitize(messagesPerField.get('termsAccepted'))?no_esc}</span>
        </#if>
    </section>
</#macro>

<#-- 개인정보 수집·이용 바텀시트(form 밖에 둔다) -->
<#macro privacySheet>
    <dialog id="sheet-privacy" class="sandori-sheet" aria-labelledby="sheet-privacy-title">
        <div class="sandori-sheet-head"><h2 id="sheet-privacy-title">${msg("privacyRequired")}</h2><button type="button" class="sandori-sheet-close" data-sheet-close aria-label="${msg("closeLabel")}">&times;</button></div>
        <div class="sandori-sheet-body">
            <table class="sandori-table">
                <thead><tr><th scope="col">${msg("tableKind")}</th><th scope="col">${msg("tableItems")}</th><th scope="col">${msg("tablePurpose")}</th><th scope="col">${msg("tablePeriod")}</th></tr></thead>
                <tbody>
                    <tr><th scope="row">${msg("kindRequired")}</th><td>${msg("privReqItems")}</td><td>${msg("privReqPurpose")}</td><td>${msg("privPeriod")}</td></tr>
                    <tr><th scope="row">${msg("kindOptional")}</th><td>${msg("privOptItems")}</td><td>${msg("privOptPurpose")}</td><td>${msg("privPeriod")}</td></tr>
                </tbody>
            </table>
            <p class="sandori-sheet-note">${msg("privNote")}</p>
            <a class="sandori-sheet-link" href="${properties.privacyPolicyUrl}" target="_blank" rel="noopener noreferrer">${msg("privacyPolicyLink")}</a>
        </div>
    </dialog>
</#macro>
