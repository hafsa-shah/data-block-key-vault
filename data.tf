data "azurerm_key_vault" "kyevault6" {
  name                = "beauty"
  resource_group_name = "rg-tf-state"
}

data "azurerm_key_vault_secret" "secret" {
  name         = "secret55"
  key_vault_id = data.azurerm_key_vault.kyevault6.id
}

data "azurerm_key_vault_secret" "password6" {
  name         = "password"
  key_vault_id = data.azurerm_key_vault.kyevault6.id
}