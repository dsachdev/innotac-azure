@description('Azure region for the VM resources.')
param location string

@description('VM name.')
param vmName string

@description('Network interface resource ID.')
param nicId string

@description('Linux VM admin username.')
param vmAdminUsername string

@description('SSH public key for Linux VM access.')
param vmSshPublicKey string

@description('Virtual machine size.')
param vmSize string

@description('VM image publisher.')
param vmImagePublisher string

@description('VM image offer.')
param vmImageOffer string

@description('VM image SKU.')
param vmImageSku string

@description('VM image version.')
param vmImageVersion string

resource vm 'Microsoft.Compute/virtualMachines@2024-03-01' = {
  name: vmName
  location: location
  properties: {
    hardwareProfile: {
      vmSize: vmSize
    }
    osProfile: {
      computerName: vmName
      adminUsername: vmAdminUsername
      linuxConfiguration: {
        disablePasswordAuthentication: true
        ssh: {
          publicKeys: [
            {
              path: '/home/${vmAdminUsername}/.ssh/authorized_keys'
              keyData: vmSshPublicKey
            }
          ]
        }
      }
    }
    storageProfile: {
      imageReference: {
        publisher: vmImagePublisher
        offer: vmImageOffer
        sku: vmImageSku
        version: vmImageVersion
      }
      osDisk: {
        createOption: 'FromImage'
        managedDisk: {
          storageAccountType: 'Standard_LRS'
        }
        diskSizeGB: 30
      }
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: nicId
          properties: {
            primary: true
          }
        }
      ]
    }
  }
}

output vmId string = vm.id
output vmName string = vm.name

