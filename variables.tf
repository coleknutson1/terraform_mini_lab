variable "project" {
  type        = string
  default     = "terraform-mini-lab"
  description = "Base project name for prefixing resources"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Deployment environment (dev, prod, etc.)"
}

variable "network_driver" {
  type        = string
  default     = "bridge"
  description = "Docker network driver (analogous to Azure VNet configuration)"
}

variable "nginx_image_repository" {
  type        = string
  default     = "nginx"
  description = "Docker repository for the gateway tier"
}

variable "nginx_image_tag" {
  type        = string
  default     = "stable"
  description = "Tag for the Nginx gateway image"
}

variable "nginx_host_port" {
  type        = number
  default     = 8080
  description = "Host port to publish the gateway (public endpoint analog)"
}

variable "httpd_image_repository" {
  type        = string
  default     = "httpd"
  description = "Docker repository for the API placeholder tier"
}

variable "httpd_image_tag" {
  type        = string
  default     = "latest"
  description = "Tag for the API placeholder image"
}

variable "httpd_host_port" {
  type        = number
  default     = 8081
  description = "Host port for the API placeholder"
}

variable "postgres_image_repository" {
  type        = string
  default     = "postgres"
  description = "Docker repository for the PostgreSQL database"
}

variable "postgres_image_tag" {
  type        = string
  default     = "15-alpine"
  description = "Tag for the PostgreSQL image"
}

variable "postgres_host_port" {
  type        = number
  default     = 15432
  description = "Host port to expose PostgreSQL (analogous to Azure DB endpoint)"
}

variable "postgres_db" {
  type        = string
  default     = "labdb"
  description = "Database name created inside PostgreSQL"
}

variable "postgres_user" {
  type        = string
  default     = "labadmin"
  description = "Admin username for PostgreSQL"
}

variable "postgres_password" {
  type        = string
  default     = "LabPassword123!"
  description = "Admin password for PostgreSQL"
  sensitive   = true
}
