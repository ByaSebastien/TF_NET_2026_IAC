@secure()
@description('Db Password :')
param dbPassword string

targetScope = 'subscription'

resource rg 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: 'TF_NET_2026_ResourceGroup'
  location: 'westeurope'
}

module database 'modules/db.bicep' = {
  scope: resourceGroup(rg.name)
  params: {
    dbPassword: dbPassword
  }
}

module vault 'modules/vault.bicep' = {
  scope: resourceGroup(rg.name)
  params: {
    dbPassword: dbPassword
  }
}

module bend 'modules/bend.bicep' = {
  scope: resourceGroup(rg.name)
  params: {
    dbsecretUri: vault.outputs.dbsecretUri
  }
}

module fend 'modules/fend.bicep' = {
  scope: resourceGroup(rg.name)
}
