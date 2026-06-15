
@secure()
param dbPassword string

resource vault 'Microsoft.KeyVault/vaults@2025-05-01' = {
  name: 'tf-net-2026-vault'
  location: resourceGroup().location
  properties: {
    tenantId: subscription().tenantId
    sku: {
      family: 'A'
      name: 'standard'
    }
    enableRbacAuthorization: true
    enableSoftDelete: false
  }
}

resource connectionString 'Microsoft.KeyVault/vaults/secrets@2025-05-01' = {
  name: 'dbConnectionString'
  parent: vault
  properties: {
    value: 'Server=tf-net-2026-sql-server${environment().suffixes.sqlServerHostname},1433;Initial Catalog=tf-net-2026-database;Persist Security Info=False;User ID=seb;Password=${dbPassword};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'
  }
}

output dbsecretUri string = connectionString.properties.secretUriWithVersion
