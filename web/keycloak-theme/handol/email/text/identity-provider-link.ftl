<#ftl output_format="plainText">
${msg("hd.identityProviderLink.title")}

${msg("hd.identityProviderLink.body", identityProviderDisplayName, identityProviderContext.username, linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
