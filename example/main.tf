resource "azurerm_resource_group" "example" {
  name     = "rg-${var.name}"
  location = var.location
}
locals {
  context = {
    resource_group_name = azurerm_resource_group.example.name
    location            = azurerm_resource_group.example.location
    tags                = { environment = "dev", managed_by = "terraform", repo = "tf-module-route-table" }
  }
}
module "example" {
  source      = "../"
  name        = var.name
  context     = local.context
  next_hop_ip = "10.240.0.4"
  routes      = { default = { prefix = "0.0.0.0/0" } }
}
