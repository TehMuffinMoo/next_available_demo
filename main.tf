resource "bloxone_ipam_address_block" "vnet" {
  for_each = var.network_layout

  next_available_id = data.bloxone_ipam_address_blocks.parent.results[0].id

  cidr  = each.value.vnet_cidr
  name  = each.value.vnet_name
  space = data.bloxone_ipam_ip_spaces.ip_space.results[0].id
}

resource "bloxone_ipam_subnet" "next_available_subnet" {
  for_each = {
    for pair in local.vnet_subnet_pairs :
    pair.key => pair
  }

  next_available_id = each.value.vnet_id
  cidr              = each.value.cidr
  space             = data.bloxone_ipam_ip_spaces.ip_space.results[0].id

  name    = each.value.subnet_name
  comment = "Subnet created automatically by Terraform"
}