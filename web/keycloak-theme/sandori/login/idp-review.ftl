<#-- 소셜 첫 가입(Review Profile)에 어떤 항목을 보일지 정한다. sandori 와 handol 에 같은 파일이 있다(상속 관계가 없음).
     보임: 값이 비어 있는 필수 항목, 서버 검증 오류가 있는 항목. 접힘: 값이 있는 아이디·이메일(같은 계정이 있을 때 고칠 수 있게).
     나머지는 값을 hidden 으로 그대로 보낸다(보내지 않으면 Keycloak 이 속성을 지운다). -->
<#assign original = profile>
<#assign shown = []>
<#assign editable = []>
<#assign kept = []>
<#assign hasInput = false>
<#list original.attributes as a>
    <#assign blank = !((a.values![])?join("")?trim?has_content)>
    <#if a.name == "locale" && realm.internationalizationEnabled && locale.currentLanguageTag?has_content>
        <#assign shown += [a]><#-- 필드 매크로가 현재 언어 hidden 으로 출력한다 -->
    <#elseif messagesPerField.existsError(a.name) || (a.required && blank)>
        <#assign shown += [a]>
        <#assign hasInput = true>
    <#elseif !a.readOnly && !blank && (a.name == "username" || a.name == "email")>
        <#assign editable += [a]>
    <#elseif !a.readOnly>
        <#assign kept += [a]>
    </#if>
</#list>

<#-- 테마의 필드 매크로는 profile.attributes 를 돌므로, 그리는 동안만 목록을 좁힌다. -->
<#macro only attributes>
    <#global profile = {"attributes": attributes, "html5DataAnnotations": original.html5DataAnnotations}>
    <#nested>
    <#global profile = original>
</#macro>

<#macro hiddenValues>
    <#list kept as a>
        <#list a.values![] as value>
            <input type="hidden" name="${a.name}" value="${value}">
        </#list>
    </#list>
</#macro>
