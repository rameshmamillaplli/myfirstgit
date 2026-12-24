data "azurerm_client_config" "current" {}
resource "azurerm_key_vault" "appkey" {
  name                       = "appvault-myvault"
  location                   = azurerm_resource_group.appgrp.location
  resource_group_name        = azurerm_resource_group.appgrp.name
  rbac_authorization_enabled = false
  tenant_id                  = "29bebd42-f1ff-4c3d-9688-067e3460dc1f"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  sku_name                   = "standard"

  access_policy {
    tenant_id = "29bebd42-f1ff-4c3d-9688-067e3460dc1f"
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get"
    ]
    secret_permissions = [
      "Get",
      "Set",
      "List"
    ]

    storage_permissions = [
      "Backup",
      "Update"
    ]
  }

}
