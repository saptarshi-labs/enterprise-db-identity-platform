resource "azurerm_network_security_group" "nsg_mgmt" {
  name                = "${var.prefix}-nsg-mgmt"
  location            = azurerm_resource_group.rg_lab.location
  resource_group_name = azurerm_resource_group.rg_lab.name
  tags                = var.tags
}

resource "azurerm_subnet_network_security_group_association" "snet_nsg_mgmt" {
  subnet_id                 = azurerm_subnet.snet_mgmt.id
  network_security_group_id = azurerm_network_security_group.nsg_mgmt.id
}

resource "azurerm_network_security_rule" "allow_ssh_admin" {
  name                        = "allow-ssh-from-admin-ip"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "${var.admin_source_ip}/32"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.rg_lab.name
  network_security_group_name = azurerm_network_security_group.nsg_mgmt.name
}
