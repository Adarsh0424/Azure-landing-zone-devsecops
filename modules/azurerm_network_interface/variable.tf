variable "nics" {
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    subnet_key                    = string
    private_ip_address_allocation = string
  }))
}

variable "subnet_ids" {
  type        = map(string)
  description = "Map of subnet keys to their subnet IDs outputted from azurerm_subnet module"
}
