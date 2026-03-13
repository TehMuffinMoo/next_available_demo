variable "next_available_names" {
  type        = list(string)
  description = "List of names for the next available address blocks"
  default     = ["next_block_1", "next_block_2", "next_block_3"]
}

data "bloxone_ipam_ip_spaces" "ip_space" {
  filters = {
    "name" = "azure_ip_space"
  }
}

resource "bloxone_ipam_address_block" "vnet" {
  address = "10.0.0.0"
  cidr    = 24
  name    = "azure-vnet"
  space   = data.bloxone_ipam_ip_spaces.ip_space.results[0].id
}

resource "bloxone_ipam_address_block" "example_next_available" {
  for_each = toset(var.next_available_names)

  next_available_id = bloxone_ipam_address_block.vnet.id
  cidr              = 27
  space             = data.bloxone_ipam_ip_spaces.ip_space.results[0].id

  # Other optional fields
  name    = each.value
  comment = "Example address block with tags created by the terraform provider"
}