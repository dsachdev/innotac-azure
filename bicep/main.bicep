targetScope = 'subscription'

@description('Azure region for all resources.')
param location string = 'eastus'

@description('Short prefix used for resource naming.')
@minLength(2)
@maxLength(12)
param resourcePrefix string = 'azfree'

@description('CIDR allowed to access the VM over SSH.')
param adminSourceCidr string

@description('Linux VM admin username.')
param vmAdminUsername string

@description('SSH public key for Linux VM access.')
param vmSshPublicKey string

@description('SQL administrator username.')
param sqlAdminUsername string

@secure()
@description('SQL administrator password.')
param sqlAdminPassword string

@description('Optional firewall rules for approved SQL clients.')
param sqlFirewallRules array = []

@description('Virtual machine size.')
param vmSize string = 'Standard_B1s'

@description('Publisher for the Linux VM image.')
param vmImagePublisher string = 'Canonical'

@description('Offer for the Linux VM image.')
param vmImageOffer string = '0001-com-ubuntu-server-jammy'

@description('SKU for the Linux VM image.')
param vmImageSku string = '22_04-lts-gen2'

@description('Version for the Linux VM image.')
param vmImageVersion string = 'latest'

@description('Resource group name. Defaults to rg-<prefix>-<location>.')
param resourceGroupName string = 'rg-${resourcePrefix}-${location}'

var normalizedPrefix = toLower(resourcePrefix)
var networkName = '${normalizedPrefix}-vnet'
var subnetName = '${normalizedPrefix}-subnet'
var nsgName = '${normalizedPrefix}-nsg'
var publicIpName = '${normalizedPrefix}-pip'
var nicName = '${normalizedPrefix}-nic'
var vmName = '${normalizedPrefix}-vm'
var sqlServerName = take(replace('${normalizedPrefix}sql${uniqueString(subscription().subscriptionId, resourceGroupName)}', '-', ''), 63)
var sqlDatabaseName = '${normalizedPrefix}-sqldb'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: resourceGroupName
  location: location
}

module network './modules/network.bicep' = {
  name: 'network'
  scope: rg
  params: {
    location: location
    networkName: networkName
    subnetName: subnetName
    nsgName: nsgName
    publicIpName: publicIpName
    nicName: nicName
    adminSourceCidr: adminSourceCidr
  }
}

module vm './modules/vm.bicep' = {
  name: 'vm'
  scope: rg
  params: {
    location: location
    vmName: vmName
    nicId: network.outputs.nicId
    vmAdminUsername: vmAdminUsername
    vmSshPublicKey: vmSshPublicKey
    vmSize: vmSize
    vmImagePublisher: vmImagePublisher
    vmImageOffer: vmImageOffer
    vmImageSku: vmImageSku
    vmImageVersion: vmImageVersion
  }
}

module sql './modules/sql.bicep' = {
  name: 'sql'
  scope: rg
  params: {
    location: location
    sqlServerName: sqlServerName
    sqlDatabaseName: sqlDatabaseName
    sqlAdminUsername: sqlAdminUsername
    sqlAdminPassword: sqlAdminPassword
    sqlFirewallRules: sqlFirewallRules
  }
}

output resourceGroupName string = rg.name
output vmPublicIpAddress string = network.outputs.publicIpAddress
output vmConnectionTarget string = 'ssh ${vmAdminUsername}@${network.outputs.publicIpAddress}'
output sqlServerName string = sql.outputs.sqlServerName
output sqlDatabaseName string = sql.outputs.sqlDatabaseName
output sqlFullyQualifiedDomainName string = sql.outputs.sqlFullyQualifiedDomainName
output sqlConnectionStringExample string = 'Server=tcp:${sql.outputs.sqlFullyQualifiedDomainName},1433;Initial Catalog=${sql.outputs.sqlDatabaseName};Persist Security Info=False;User ID=${sqlAdminUsername};Password=<provide-at-runtime>;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

