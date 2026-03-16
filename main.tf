resource "bloxone_ipam_address_block" "vnet" {
  for_each = toset(var.next_available_vnets)

  next_available_id = data.bloxone_ipam_address_blocks.parent.results[0].id

  cidr  = 24
  name  = "${each.value}"
  space = data.bloxone_ipam_ip_spaces.ip_space.results[0].id
}

resource "bloxone_ipam_subnet" "next_available_subnet" {
  for_each = {
    for pair in local.vnet_subnet_pairs :
    pair.key => pair
  }

  next_available_id = each.value.vnet_id
  cidr              = 27
  space             = data.bloxone_ipam_ip_spaces.ip_space.results[0].id

  name    = each.value.subnet_name
  comment = "Subnet created automatically by Terraform"
}
