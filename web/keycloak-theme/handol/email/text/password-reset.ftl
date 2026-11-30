<#ftl output_format="plainText">
${msg("hd.passwordReset.title")}

${msg("hd.passwordReset.body", linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
