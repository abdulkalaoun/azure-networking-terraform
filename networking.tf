# Create production virtual network
resource "azurerm_virtual_network" "prod" {
  name                = "vnet-prod"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  address_space       = ["10.10.0.0/16"]
}

# Create development virtual network
resource "azurerm_virtual_network" "dev" {
  name                = "vnet-dev"
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  address_space       = ["10.20.0.0/16"]
}

# Create production subnet
resource "azurerm_subnet" "prod" {
  name                 = "snet-prod"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.prod.name
  address_prefixes     = ["10.10.1.0/24"]
}

# Create development subnet
resource "azurerm_subnet" "dev" {
  name                 = "snet-dev"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.dev.name
  address_prefixes     = ["10.20.1.0/24"]
}