
module "vault_ssh_key" {
  source         = "/Users/simon.elliott/Documents/Code/New_Structure/Terraform_Modules/Azure/modules/tf-module-az-ssh-key"
  environment    = "terraform"
  name           = "vault"
  resource_group = data.azurerm_resource_group.vault.name
  keyvault       = null #module.vault_keyvault.id
}
#module "vault_keyvault" {
#  source              = "/Users/simon.elliott/Documents/Code/New_Structure/Terraform_Modules/Azure/modules/tf-module-az-keyvault"
#  name                = "vault"
#  environment         = "terraform"
#  resource_group      = data.azurerm_resource_group.vault.name
#  key_permissions     = ["Get", "List", "Recover", "Delete"]
#  secret_permissions  = ["Get", "List", "Set", "Recover", "Delete"]
#  storage_permissions = ["Get", "List", "Recover", "Delete"]
#  kv_access_policy = local.kv_access_policy
#}