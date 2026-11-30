<#import "template.ftl" as layout>
<#import "parts.ftl" as parts>
<@layout.registrationLayout displayInfo=false displayMessage=false; section>
    <#if section = "header">
        ${msg("deleteAccountConfirm")}
    <#elseif section = "form">
        <@parts.frame title=msg("deleteAccountConfirm")>
            <form class="sandori-form" action="${url.loginAction}" method="post">
                <div class="sandori-message sandori-message-warning">${msg("irreversibleAction")}</div>
                <div class="sandori-info-card">
                    <p>${msg("deletingImplies")}</p>
                    <ul class="sandori-list">
                        <li>${msg("loggingOutImmediately")}</li>
                        <li>${msg("errasingData")}</li>
                    </ul>
                </div>
                <p class="sandori-input-message">${msg("finalDeletionConfirmation")}</p>
                <input class="sandori-btn sandori-btn-danger" type="submit" value="${msg("doConfirmDelete")}">
                <#if triggered_from_aia>
                    <button class="sandori-btn sandori-btn-secondary" type="submit" name="cancel-aia" value="true">${msg("doCancel")}</button>
                </#if>
            </form>
        </@parts.frame>
    </#if>
</@layout.registrationLayout>
