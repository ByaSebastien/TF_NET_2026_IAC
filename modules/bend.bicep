
@secure()
param dbsecretUri string

resource vault 'Microsoft.KeyVault/vaults@2025-05-01' existing = {
  name: 'tf-net-2026-vault'
}

resource kvAccess 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(app.id, vault.id, 'kvAccess')
  scope: vault
  properties: {
    principalId: app.identity.principalId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '4633458b-17de-408a-b874-0445c86b69e6')
  }
}

resource plan 'Microsoft.Web/serverfarms@2025-03-01' = {
  name: 'tf-net-2026-plan'
  location: resourceGroup().location
  sku: {
    name: 'F1'
  }
  kind: 'windows'
}

resource app 'Microsoft.Web/sites@2025-03-01' = {
  name: 'tf-net-2026-bend-app'
  location: resourceGroup().location
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    serverFarmId: plan.id
    enabled: true
    httpsOnly: true
  }
}

resource webSettings 'Microsoft.Web/sites/config@2025-03-01' = {
  name: 'web'
  parent: app
  properties: {
    netFrameworkVersion: 'v10.0'
    metadata: [
      {
        name: 'CURRENT_STACK'
        value: 'dotnet'
      }
    ]
    webSocketsEnabled: true
    connectionStrings: [
      {
        name: 'Main'
        connectionString: '@microsoft.KeyVault(SecretUri=${dbsecretUri})'
        type: 'SQLAzure'
      }
    ]
  }
}
