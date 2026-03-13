terraform {
  required_providers {
    bloxone = {
      source  = "infobloxopen/bloxone"
      version = "1.5.4"
    }
  }
}

data "bloxone_ipam_address_blocks" "parent_address_block" {
  tag_filters = {
    "Region" = "UKW"
  }
}

data "bloxone_ipam_next_available_address_blocks" "next_available" {
  id                  = data.bloxone_ipam_address_blocks.parent_address_block.results.0.id
  address_block_count = 2
  cidr                = 27
}

output "subnets" {
    value = data.bloxone_ipam_next_available_address_blocks.next_available
}
