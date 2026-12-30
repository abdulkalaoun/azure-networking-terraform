# Create a resource group
resource "azurerm_resource_group" "lab" {
  name     = "rg-az700-lab01"
  location = "Westus2"
}