variable "project" {
  type        = string
  description = "Project name for labeling"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
}

variable "postgres_volume_name" {
  type        = string
  description = "Name of the PostgreSQL data volume"
}

variable "nginx_volume_name" {
  type        = string
  description = "Name of the Nginx config volume"
}
