variable "rg_name" {
  type        = string
  
}

variable "location" {
  type        = string

}

resource "azurerm_storage_account" "example" {
  name                     = "examplestoraccvansh"
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags = { "environment" = "dev" }

}

resource "azurerm_storage_container" "example" {
  name                  = "myvnahsstr"
  storage_account_name  = azurerm_storage_account.example.name
  container_access_type = "private"
}