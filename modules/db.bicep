
@secure()
param dbPassword string

resource sql_server 'Microsoft.Sql/servers@2025-01-01' = {
  name: 'tf-net-2026-sql-server'
  location: resourceGroup().location
  properties: {
    administratorLogin: 'seb'
    administratorLoginPassword: dbPassword
    publicNetworkAccess: 'Enabled'
    restrictOutboundNetworkAccess: 'Enabled'
  }
}

resource firewall_local 'Microsoft.Sql/servers/firewallRules@2025-01-01' = {
  name: 'AllowLocalIp'
  parent: sql_server
  properties: {
    startIpAddress: '192.168.0.86'
    endIpAddress: '192.168.0.86'
  }
}

resource firewall_azure 'Microsoft.Sql/servers/firewallRules@2025-01-01' = {
  name: 'AllowAzureServices'
  parent: sql_server
  properties: {
    startIpAddress: '0.0.0.0'
    endIpAddress: '0.0.0.0'
  }
}

resource database 'Microsoft.Sql/servers/databases@2025-01-01' = {
  name: 'tf-net-2026-database'
  parent: sql_server
  location: resourceGroup().location
  sku: {
    name: 'Basic'
  }
}
