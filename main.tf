terraform {
  required_version = ">=1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }


    backend "remote" {
    hostname = "app.terraform.io"
    organization = "VA-Terraform-2025"

    workspaces {
        name = "storage-workspace"
    }
  }
}

provider "azurerm" {
  features {}
}


resource "azurerm_resource_group" "example" {
  location = var.location
  name     = "rg-test-eu-001"
}

module "str" {
  source = "./module"
  rg_name = azurerm_resource_group.example.name
  location = var.location

}