
resource app 'Microsoft.Web/staticSites@2025-03-01' = {
  name: 'tf-net-2026-fend'
  location: resourceGroup().location
  sku: {
    name: 'Free'
    tier: 'Free'
  }
  properties: {}
}
