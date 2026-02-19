output "network_id" {
  value       = docker_network.app_network.id
  description = "ID of the Docker network"
}

output "network_name" {
  value       = docker_network.app_network.name
  description = "Name of the Docker network"
}
