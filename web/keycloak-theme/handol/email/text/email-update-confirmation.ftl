<#ftl output_format="plainText">
${msg("hd.emailUpdateConfirmation.title")}

${msg("hd.emailUpdateConfirmation.body", newEmail, linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
