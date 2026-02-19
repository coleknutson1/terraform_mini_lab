terraform {
  required_version = ">= 1.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }

  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "docker" {
  # Leave `host` unset so Terraform uses the `DOCKER_HOST` environment
  # or the current Docker context/socket. This allows using Docker
  # Desktop's user socket (e.g. /home/cole/.docker/desktop/docker.sock).
}
