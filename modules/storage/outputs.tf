output "postgres_volume_id" {
  value       = docker_volume.postgres_data.id
  description = "ID of the PostgreSQL data volume"
}

output "nginx_volume_id" {
  value       = docker_volume.nginx_config.id
  description = "ID of the Nginx config volume"
}

output "postgres_volume_name" {
  value       = docker_volume.postgres_data.name
  description = "Name of the PostgreSQL data volume"
}

output "nginx_volume_name" {
  value       = docker_volume.nginx_config.name
  description = "Name of the Nginx config volume"
}
