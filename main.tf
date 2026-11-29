resource "azurerm_route_table" "this" {
  name                          = var.name
  resource_group_name           = var.context.resource_group_name
  location                      = var.context.location
  bgp_route_propagation_enabled = false
  tags                          = var.context.tags
  dynamic "route" {
    for_each = var.routes
    content {
      name                   = route.key
      address_prefix         = route.value.prefix
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = var.next_hop_ip
    }
  }
}
