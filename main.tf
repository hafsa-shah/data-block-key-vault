resource "azurerm_resource_group" "rg2" {
  for_each = var.var66
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_virtual_network" "vnet5" {
  for_each            = var.var66
  name                = each.value.vnet_name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.rg2[each.key].name
  address_space       = each.value.address_space
}

resource "azurerm_subnet" "sub88" {
  for_each             = var.var66
  name                 = each.value.sub_name
  virtual_network_name = azurerm_virtual_network.vnet5[each.key].name
  address_prefixes     = each.value.address_prefixes
  resource_group_name  = azurerm_resource_group.rg2[each.key].name
}
# resource "azurerm_subnet" "bastion_subnet" {
#   for_each = var.var66
#   name                 = "AzureBastionSubnet"
#   resource_group_name  = azurerm_resource_group.rg2[each.key].name
#   virtual_network_name = azurerm_virtual_network.vnet5[each.key].name
#   address_prefixes     = ["10.0.2.0/26"]
# }

# resource "azurerm_network_security_group" "nsg" {
#   for_each = var.var66
#   name                = "vm-nsg"
#   location            = each.value.location
#   resource_group_name = azurerm_resource_group.rg2[each.key].name
# }


# resource "azurerm_public_ip" "pip900" {
#   for_each            = var.var66
#   name                = each.value.ip_name
#   location            = each.value.location
#   resource_group_name = azurerm_resource_group.rg2[each.key].name
#   allocation_method   = "Static"
# }

resource "azurerm_network_interface" "nic6" {
  for_each            = var.var66
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.rg2[each.key].name
  ip_configuration {
    name      = "ip67"
    subnet_id = azurerm_subnet.sub88[each.key].id
    # public_ip_address_id          = azurerm_public_ip.pip900[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "vmcloud1" {
  for_each                        = var.var66
  name                            = each.value.vm_name
  location                        = each.value.location
  resource_group_name             = azurerm_resource_group.rg2[each.key].name
  size                            = "Standard_D2s_v3"
  admin_username                  = data.azurerm_key_vault_secret.secret.value
  admin_password                  = data.azurerm_key_vault_secret.password6.value
  disable_password_authentication = "false"
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  network_interface_ids = [azurerm_network_interface.nic6[each.key].id]
  os_disk {
    name                 = "candisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

}