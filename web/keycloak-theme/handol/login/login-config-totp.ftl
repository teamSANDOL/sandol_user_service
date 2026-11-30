<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<#import "password-commons.ftl" as passwordCommons>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("loginTotpTitle")}
    <#elseif section = "form">
        <@parts.frame title=msg("loginTotpTitle") showMessage=!messagesPerField.existsError('totp','userLabel')>
            <ol id="kc-totp-settings" class="sandori-info-card sandori-list">
                <li>
                    <p>${msg("loginTotpStep1")}</p>
                    <ul id="kc-totp-supported-apps" class="sandori-list">
                        <#list totp.supportedApplications as app>
                            <li>${msg(app)}</li>
                        </#list>
                    </ul>
                </li>
                <#if mode?? && mode = "manual">
                    <li>
                        <p>${msg("loginTotpManualStep2")}</p>
                        <p class="sandori-secret"><span id="kc-totp-secret-key">${totp.totpSecretEncoded}</span></p>
                        <p><a class="sandori-text-link" href="${totp.qrUrl}" id="mode-barcode">${msg("loginTotpScanBarcode")}</a></p>
                    </li>
                    <li>
                        <p>${msg("loginTotpManualStep3")}</p>
                        <ul class="sandori-list">
                            <li id="kc-totp-type">${msg("loginTotpType")}: ${msg("loginTotp." + totp.policy.type)}</li>
                            <li id="kc-totp-algorithm">${msg("loginTotpAlgorithm")}: ${totp.policy.getAlgorithmKey()}</li>
                            <li id="kc-totp-digits">${msg("loginTotpDigits")}: ${totp.policy.digits}</li>
                            <#if totp.policy.type = "totp">
                                <li id="kc-totp-period">${msg("loginTotpInterval")}: ${totp.policy.period}</li>
                            <#elseif totp.policy.type = "hotp">
                                <li id="kc-totp-counter">${msg("loginTotpCounter")}: ${totp.policy.initialCounter}</li>
                            </#if>
                        </ul>
                    </li>
                <#else>
                    <li>
                        <p>${msg("loginTotpStep2")}</p>
                        <img id="kc-totp-secret-qr-code" class="sandori-qr" src="data:image/png;base64, ${totp.totpSecretQrCode}" alt="Figure: Barcode">
                        <p><a class="sandori-text-link" href="${totp.manualUrl}" id="mode-manual">${msg("loginTotpUnableToScan")}</a></p>
                    </li>
                </#if>
                <li>
                    <p>${msg("loginTotpStep3")}</p>
                    <p>${msg("loginTotpStep3DeviceName")}</p>
                </li>
            </ol>
            <form id="kc-totp-settings-form" class="sandori-form" action="${url.loginAction}" method="post">
                <div class="sandori-input-group">
                    <label for="totp">${msg("authenticatorCode")} <span class="sandori-required" aria-hidden="true">*</span></label>
                    <input type="text" id="totp" name="totp" autocomplete="one-time-code" class="sandori-input" aria-invalid="<#if messagesPerField.existsError('totp')>true</#if>" inputmode="numeric" dir="ltr">
                <#if messagesPerField.existsError('totp')>
                    <span id="input-error-otp-code" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('totp'))?no_esc}</span>
                </#if>
                </div>
                <input type="hidden" id="totpSecret" name="totpSecret" value="${totp.totpSecret}">
                <#if mode??><input type="hidden" id="mode" name="mode" value="${mode}"/></#if>
                <div class="sandori-input-group">
                    <label for="userLabel">${msg("loginTotpDeviceName")} <#if totp.otpCredentials?size gte 1><span class="sandori-required" aria-hidden="true">*</span></#if></label>
                    <input type="text" class="sandori-input" id="userLabel" name="userLabel" autocomplete="off" aria-invalid="<#if messagesPerField.existsError('userLabel')>true</#if>" dir="ltr">
                <#if messagesPerField.existsError('userLabel')>
                    <span id="input-error-otp-label" class="sandori-field-error" aria-live="polite">${kcSanitize(messagesPerField.get('userLabel'))?no_esc}</span>
                </#if>
                </div>
                <@passwordCommons.logoutOtherSessions/>
                <input class="sandori-btn" type="submit" id="saveTOTPBtn" value="${msg("doSubmit")}">
                <#if isAppInitiatedAction??>
                    <button class="sandori-btn sandori-btn-secondary" type="submit" id="cancelTOTPBtn" name="cancel-aia" value="true" formnovalidate>${msg("doCancel")}</button>
                </#if>
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
