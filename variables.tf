variable "network_layout" {
  type = map(object({
    vnet_name   = string
    vnet_cidr   = number
    subnets     = map(object({
      name = string
      cidr = number
    }))
  }))

  description = "Customisable VNet and subnet layout including CIDR sizes"

  default = {
    vnet1 = {
      vnet_name = "Virtual Network 1"
      vnet_cidr = 24
      subnets = {
        1 = {
            name = "Subnet 1"
            cidr = 25
        }
        2 = {
            name = "Subnet 2"
            cidr = 26
        }
      }
    }
    vnet2 = {
      vnet_name = "Virtual Network 2"
      vnet_cidr = 24
      subnets = {
        a = {
            name = "Subnet A"
            cidr = 27
        }
        b = {
            name = "Subnet B"
            cidr = 26
        }
        c = {
            name = "Subnet C"
            cidr = 27
        }
      }
    }
  }
}

variable "region" {
    default = "UKW"
}

variable "ip_space" {
    default = "tf-demo"
}