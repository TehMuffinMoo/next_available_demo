locals {
  vnet_subnet_pairs = flatten([
    for vnet_key, vnet in var.network_layout : [
      for subnet_key, subnet in vnet.subnets : {
        key         = "${vnet_key}-${subnet_key}"
        vnet_id     = bloxone_ipam_address_block.vnet[vnet_key].id
        subnet_name = subnet.name
        cidr        = subnet.cidr
      }
    ]
  ])
}