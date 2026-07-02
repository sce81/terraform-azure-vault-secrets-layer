data "azurerm_resource_group" "terraform" {
  name = "terraform"
}

data "azurerm_resource_group" "vault" {
  name = "vault"
}


data "azurerm_subscription" "current" {
}

data "azurerm_storage_account" "main" {
  name                = local.storage_account_name
  resource_group_name = data.azurerm_resource_group.terraform.name
}

data "azurerm_virtual_machine_scale_set" "vault" {
  name                = "vault-scale-set"
  resource_group_name = data.azurerm_resource_group.vault.name
}

locals {
  storage_account_name = substr(data.azurerm_subscription.current.tenant_id, -12, -1)

  kv_access_policy = [
    {
      object_id          = "9119fb45-c3a2-49a9-8caf-e92a02a2b9a7"
      key_permissions    = ["Backup", "Create", "Decrypt", "Delete", "Encrypt", "Get", "Import", "List", "Purge", "Recover", "Restore", "Sign", "UnwrapKey", "Update", "Verify", "WrapKey"]
      secret_permissions = ["Backup", "Delete", "Get", "List", "Purge", "Recover", "Restore", "Set"]
    },
    {
      object_id          = lookup(data.azurerm_virtual_machine_scale_set.vault.identity[0], "principal_id")
      key_permissions    = ["Create", "Delete", "Import", "Update", "Get"]
      secret_permissions = ["Get"]
    },

  ]
}
