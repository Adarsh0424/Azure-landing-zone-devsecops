output "subnet_ids" {
  description = "Map of subnet keys to their created Azure resource IDs"
  value       = { for k, v in azurerm_subnet.subnet : k => v.id }
}
