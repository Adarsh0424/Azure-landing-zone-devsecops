output "nic_ids" {
  description = "Map of NIC keys to NIC IDs"

  value = {
    for k, v in azurerm_network_interface.nic :
    k => v.id
  }
}
