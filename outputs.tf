output "web_servers_ids" {
  description = "IDs de todas las instancias web"
  value       = { for k, v in module.web_servers : k => v.instance_id }
}

output "web_servers_private_ips" {
  description = "IPs privadas de todas las instancias web"
  value       = { for k, v in module.web_servers : k => v.instance_private_ip }
  sensitive   = true
}