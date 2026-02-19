output "postgres_container_id" {
  value       = docker_container.postgres.id
  description = "Container ID for PostgreSQL"
}

output "httpd_container_id" {
  value       = docker_container.httpd.id
  description = "Container ID for the HTTP API placeholder"
}

output "nginx_container_id" {
  value       = docker_container.nginx.id
  description = "Container ID for the Nginx gateway"
}

output "nginx_endpoint" {
  value       = "http://localhost:${var.nginx_host_port}"
  description = "Public endpoint for the Nginx gateway"
}

output "httpd_endpoint" {
  value       = "http://localhost:${var.httpd_host_port}"
  description = "Public endpoint for the API container"
}

output "postgres_endpoint" {
  value       = "localhost:${var.postgres_host_port}"
  description = "Host and port to reach PostgreSQL from the host"
}
