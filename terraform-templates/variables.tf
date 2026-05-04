variable "resource_group_name" {
  description = "Existing Azure resource group name."
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name."
  type        = string
}

variable "vnet_address_space" {
  description = "VNet address space."
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnet_name" {
  description = "Subnet name."
  type        = string
  default     = "main-zz"
}

variable "subnet_address_prefixes" {
  description = "Subnet address prefix."
  type        = list(string)
  default     = ["10.10.1.0/24"]
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default = {
    environment = "lab"
    managed_by  = "terraform"
  }
}