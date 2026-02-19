variable "project" {
  type        = string
  description = "Project name used for labeling compute resources"
}

variable "environment" {
  type        = string
  description = "Deployment environment identifier"
}

variable "network_name" {
  type        = string
  description = "Name of the Docker network for joins"
}

variable "postgres_image_repository" {
  type        = string
  description = "Docker image repository for PostgreSQL"
}

variable "postgres_image_tag" {
  type        = string
  description = "Tag for the PostgreSQL image"
}

variable "postgres_container_name" {
  type        = string
  description = "Container name for the PostgreSQL service"
}

variable "postgres_host_port" {
  type        = number
  description = "Host port mapped to PostgreSQL"
}

variable "postgres_db" {
  type        = string
  description = "Database name created by PostgreSQL"
}

variable "postgres_user" {
  type        = string
  description = "PostgreSQL admin user"
}

variable "postgres_password" {
  type        = string
  description = "PostgreSQL admin password"
  sensitive   = true
}

variable "postgres_volume_name" {
  type        = string
  description = "Volume for PostgreSQL data"
}

variable "httpd_image_repository" {
  type        = string
  description = "Docker image repository for the HTTP API placeholder"
}

variable "httpd_image_tag" {
  type        = string
  description = "Tag for the HTTP API image"
}

variable "httpd_container_name" {
  type        = string
  description = "Container name for the HTTP API placeholder"
}

variable "httpd_host_port" {
  type        = number
  description = "Host port for the HTTP API placeholder"
}

variable "nginx_image_repository" {
  type        = string
  description = "Docker image repository for Nginx"
}

variable "nginx_image_tag" {
  type        = string
  description = "Tag for the Nginx image"
}

variable "nginx_container_name" {
  type        = string
  description = "Container name for the Nginx gateway"
}

variable "nginx_host_port" {
  type        = number
  description = "Host port for the Nginx gateway"
}

variable "nginx_volume_name" {
  type        = string
  description = "Volume used to persist Nginx config content"
}
