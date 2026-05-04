param vnetName string = 'bicep-vnet-zz'
param location string = resourceGroup().location
param addressPrefix string = '10.1.0.0/16'

param subnetName string = 'main-zz'
param subnetPrefix string = '10.1.0.0/24'

resource vnet 'Microsoft.Network/virtualNetworks@2024-05-01' = {
  name: vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [
      {
        name: subnetName
        properties: {
          addressPrefix: subnetPrefix
        }
      }
    ]
  }
}

output vnetId string = vnet.id