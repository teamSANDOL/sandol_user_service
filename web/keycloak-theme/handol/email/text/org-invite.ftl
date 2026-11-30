<#ftl output_format="plainText">
${msg("hd.orgInvite.title")}

${msg("hd.orgInvite.body", organization.name, linkExpirationFormatter(linkExpiration))}

${link}

${msg("hdExpire", linkExpirationFormatter(linkExpiration))}

${msg("hdIgnore")}
