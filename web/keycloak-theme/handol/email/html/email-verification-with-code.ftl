<#import "template.ftl" as layout>
<@layout.emailLayout>
<h1 style="margin:0 0 16px;font-size:20px;font-weight:800;text-align:center;">${msg("hd.emailVerificationCode.title")}</h1>
<p style="margin:0 0 20px;font-size:14px;line-height:1.7;text-align:center;">${msg("hd.emailVerificationCode.body")}</p>
<div style="margin:0 0 8px;padding:16px;border:1px solid #D5DAE5;border-radius:12px;font-size:28px;font-weight:800;letter-spacing:6px;text-align:center;">${code}</div>
<p style="margin:20px 0 0;font-size:12px;line-height:1.6;color:#808080;text-align:center;word-break:break-all;">${msg("hdIgnore")}</p>
</@layout.emailLayout>
