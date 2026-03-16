locals {
  vnet_subnet_pairs = flatten([
    for vnet_key, vnet in var.network_layout : [
      for subnet_name in vnet.subnets : {
        key         = "${vnet_key}-${subnet_name}"
        vnet_id     = bloxone_ipam_address_block.vnet[vnet_key].id
        subnet_name = subnet_name
      }
    ]
  ])
}