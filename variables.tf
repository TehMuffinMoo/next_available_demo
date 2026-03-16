variable "next_available_vnets" {
  type        = list(string)
  description = "List of names for the next available address blocks"
  default     = ["vnet1", "vnet2"]
}

variable "next_available_subnets" {
  type        = list(string)
  description = "List of names for the next available address blocks"
  default     = ["subnet1", "subnet2", "subnet3"]
}