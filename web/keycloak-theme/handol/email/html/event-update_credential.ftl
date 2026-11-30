<#import "template.ftl" as layout>
<@layout.emailLayout>
<h1 style="margin:0 0 16px;font-size:20px;font-weight:800;text-align:center;">${msg("hd.eventUpdateCredential.title")}</h1>
<p style="margin:0 0 20px;font-size:14px;line-height:1.7;text-align:center;">${msg("hd.eventUpdateCredential.body", event.getDetail("credential_type")!"unknown", event.date, event.ipAddress)}</p>
<p style="margin:20px 0 0;font-size:12px;line-height:1.6;color:#808080;text-align:center;word-break:break-all;">${msg("hdNotMe")}<br><a href="mailto:contact@quanect.kr" style="color:#3882D3;">contact@quanect.kr</a></p>
</@layout.emailLayout>
