terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "cloudscale" {
  name     = "cloudscale-rg"
  location = "West Europe"
}

resource "azurerm_container_group" "cloudscale" {
  name                = "cloudscale-container"
  location            = "francecentral"
  resource_group_name = azurerm_resource_group.cloudscale.name
  ip_address_type     = "Public"
  os_type             = "Linux"

  container {
    name   = "cloudscale"
    image  = "farah4483/cloudscale:v1"
    cpu    = "1"
    memory = "1.5"

    ports {
      port     = 80
      protocol = "TCP"
    }
  }
}

output "website_url" {
  value = "http://${azurerm_container_group.cloudscale.ip_address}"
}
