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

  subscription_id = trimspace(var.azure_subscription_id)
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

  image_registry_credential {
    server   = "index.docker.io"
    username = "farah4483"
    password = var.dockerhub_token
  }

  container {
    name   = "cloudscale"
    image  = var.docker_image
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
