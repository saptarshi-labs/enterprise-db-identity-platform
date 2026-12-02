resource "azurerm_resource_group" "rg_lab" {
  name     = "${var.prefix}-rg-lab"
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "vnet_lab" {
  name                = "${var.prefix}-vnet-lab"
  location            = azurerm_resource_group.rg_lab.location
  resource_group_name = azurerm_resource_group.rg_lab.name
  address_space       = [var.vnet_ip_range]
  tags                = var.tags
}

resource "azurerm_subnet" "snet_mgmt" {
  name                 = "${var.prefix}-snet-mgmt"
  resource_group_name  = azurerm_resource_group.rg_lab.name
  virtual_network_name = azurerm_virtual_network.vnet_lab.name
  address_prefixes     = [var.control_vm_subnet_prefix]
}
