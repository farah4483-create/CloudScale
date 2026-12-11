terraform {
  backend "azurerm" {
    resource_group_name  = "cloudscale-rg"
    storage_account_name = "cloudscaletf4483"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
    use_azuread_auth     = true
  }
}