<#-- base 테마 대체: name·value 는 같고 한돌이 체크박스 모양만 입힌다. -->
<#macro logoutOtherSessions>
    <label class="sandori-check-row" for="logout-sessions">
        <input type="checkbox" id="logout-sessions" name="logout-sessions" value="on">
        <span class="sandori-checkmark" aria-hidden="true"></span>
        <span>${msg("logoutOtherSessions")}</span>
    </label>
</#macro>
