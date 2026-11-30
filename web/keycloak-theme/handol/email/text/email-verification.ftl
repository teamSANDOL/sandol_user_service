<#ftl output_format="plainText">
${msg("hd.emailVerification.title")}

${msg("hd.emailVerification.body", linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
