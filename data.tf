data "bloxone_ipam_ip_spaces" "ip_space" {
  filters = {
    "name" = var.ip_space
  }
}

data "bloxone_ipam_address_blocks" "parent" {
  filters = {
    space   = data.bloxone_ipam_ip_spaces.ip_space.results[0].id
  }
  tag_filters = {
    region = var.region
  }
}