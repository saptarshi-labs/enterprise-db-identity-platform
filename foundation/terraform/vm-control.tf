resource "azurerm_public_ip" "pip_vm_control" {
  name                = "${var.prefix}-pip-vm-control"
  location            = azurerm_resource_group.rg_lab.location
  resource_group_name = azurerm_resource_group.rg_lab.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_network_interface" "nic_vm_control" {
  name                = "${var.prefix}-nic-vm-control"
  location            = azurerm_resource_group.rg_lab.location
  resource_group_name = azurerm_resource_group.rg_lab.name
  tags                = var.tags

  ip_configuration {
    name                          = "primary"
    subnet_id                     = azurerm_subnet.snet_mgmt.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip_vm_control.id
  }
}

resource "azurerm_linux_virtual_machine" "vm_control" {
  name                            = "${var.prefix}-vm-control"
  location                        = azurerm_resource_group.rg_lab.location
  resource_group_name             = azurerm_resource_group.rg_lab.name
  size                            = var.control_vm_size
  admin_username                  = var.admin_user_name
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.nic_vm_control.id]
  tags                            = var.tags

  admin_ssh_key {
    username   = var.admin_user_name
    public_key = file(pathexpand(var.ssh_public_key_path))
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
    disk_size_gb         = var.control_vm_disk
  }

  source_image_reference {
    publisher = "resf"
    offer     = "rockylinux-x86_64"
    sku       = "9-base"
    version   = "latest"
  }

  plan {
    publisher = "resf"
    product   = "rockylinux-x86_64"
    name      = "9-base"
  }

  boot_diagnostics {}
}

resource "azurerm_dev_test_global_vm_shutdown_schedule" "shutdown_vm_control" {
  virtual_machine_id    = azurerm_linux_virtual_machine.vm_control.id
  location              = azurerm_resource_group.rg_lab.location
  enabled               = true
  daily_recurrence_time = var.auto_shutdown_time
  timezone              = "India Standard Time"
  tags                  = var.tags

  notification_settings {
    enabled = false
  }
}