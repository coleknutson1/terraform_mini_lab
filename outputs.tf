output "nginx_endpoint" {
  value       = module.compute.nginx_endpoint
  description = "URL for the Nginx gateway (public access point)"
}

output "api_endpoint" {
  value       = module.compute.httpd_endpoint
  description = "URL for the API placeholder container"
}

output "postgres_endpoint" {
  value       = module.compute.postgres_endpoint
  description = "Host and port to reach PostgreSQL"
}

output "network_name" {
  value       = module.networking.network_name
  description = "Docker network created by the networking module"
}

output "postgres_volume" {
  value       = module.storage.postgres_volume_name
  description = "Name of the managed PostgreSQL data volume"
}

output "nginx_volume" {
  value       = module.storage.nginx_volume_name
  description = "Name of the managed Nginx config volume"
}
