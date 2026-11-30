<#macro emailLayout>
<!doctype html>
<html lang="${locale.language}" dir="${(ltr)?then('ltr','rtl')}">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"></head>
<body style="margin:0;padding:0;background:#FDFDFD;font-family:Pretendard,'Apple SD Gothic Neo','Malgun Gothic',sans-serif;color:#040404;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#FDFDFD;padding:32px 16px;"><tr><td align="center">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:440px;background:#FFFFFF;border:1px solid #D5DAE5;border-radius:12px;"><tr><td style="padding:36px 32px;">
<div style="text-align:center;padding-bottom:28px;"><img src="${properties.logoUrl}" width="120" alt="${msg("hdBrand")}" style="display:inline-block;width:120px;height:auto;border:0;font-size:22px;font-weight:800;color:#3882D3;"></div>
<#nested>
</td></tr></table>
<div style="max-width:440px;padding-top:20px;font-size:12px;line-height:1.6;color:#808080;text-align:center;">${msg("hdFooter")}</div>
</td></tr></table>
</body>
</html>
</#macro>
