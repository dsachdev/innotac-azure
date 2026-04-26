@description('Azure region for the SQL resources.')
param location string

@description('SQL logical server name.')
param sqlServerName string

@description('SQL database name.')
param sqlDatabaseName string

@description('SQL administrator username.')
param sqlAdminUsername string

@secure()
@description('SQL administrator password.')
param sqlAdminPassword string

@description('Optional firewall rules for approved SQL clients.')
param sqlFirewallRules array = []

resource sqlServer 'Microsoft.Sql/servers@2023-08-01-preview' = {
  name: sqlServerName
  location: location
  properties: {
    administratorLogin: sqlAdminUsername
    administratorLoginPassword: sqlAdminPassword
    publicNetworkAccess: 'Enabled'
    minimalTlsVersion: '1.2'
    restrictOutboundNetworkAccess: 'Disabled'
    version: '12.0'
  }
}

resource sqlDatabase 'Microsoft.Sql/servers/databases@2023-08-01-preview' = {
  parent: sqlServer
  name: sqlDatabaseName
  location: location
  sku: {
    name: 'GP_S_Gen5'
    tier: 'GeneralPurpose'
    family: 'Gen5'
    capacity: 1
  }
  properties: {
    autoPauseDelay: 60
    catalogCollation: 'SQL_Latin1_General_CP1_CI_AS'
    collation: 'SQL_Latin1_General_CP1_CI_AS'
    computeModel: 'Serverless'
    minCapacity: 0.5
    requestedBackupStorageRedundancy: 'Local'
    zoneRedundant: false
    maxSizeBytes: 34359738368
    readScale: 'Disabled'
  }
}

resource firewallRules 'Microsoft.Sql/servers/firewallRules@2023-08-01-preview' = [for rule in sqlFirewallRules: {
  parent: sqlServer
  name: rule.name
  properties: {
    startIpAddress: rule.startIpAddress
    endIpAddress: rule.endIpAddress
  }
}]

output sqlServerName string = sqlServer.name
output sqlDatabaseName string = sqlDatabase.name
output sqlFullyQualifiedDomainName string = sqlServer.properties.fullyQualifiedDomainName

