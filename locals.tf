locals {
  vnet_subnet_pairs = flatten([
    for vnet_key, vnet in bloxone_ipam_address_block.vnet : [
      for subnet_name in var.next_available_subnets : {
        key         = "${vnet_key}-${subnet_name}"
        vnet_id     = vnet.id
        subnet_name = subnet_name
      }
    ]
  ])
}