variable "network_layout" {
  type = map(object({
    vnet_name = string
    subnets   = list(string)
  }))

  description = "Customisable VNet-to-subnet mapping"

  default = {
    vnet1 = {
      vnet_name = "vnet1"
      subnets   = ["subnet1", "subnet2"]
    }
    vnet2 = {
      vnet_name = "vnet2"
      subnets   = ["subnetA", "subnetB", "subnetC"]
    }
  }
}

variable "region" {
    default = "UKW"
}

variable "ip_space" {
    default = "tf-demo"
}