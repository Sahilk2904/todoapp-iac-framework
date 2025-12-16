resource "azurerm_public_ip" "s-pip" {
  for_each            = var.public-ip
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method

  sku      = lookup(each.value, "sku", "Standard")
  sku_tier = lookup(each.value, "sku_tier", "Regional")

}
