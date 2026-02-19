variable "project" {
  type        = string
  description = "Project name for labeling resources"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev/prod)"
}

variable "network_name" {
  type        = string
  description = "Name of the Docker network"
}

variable "driver" {
  type        = string
  default     = "bridge"
  description = "Docker network driver"
}
