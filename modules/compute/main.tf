resource "docker_image" "postgres" {
  name         = "${var.postgres_image_repository}:${var.postgres_image_tag}"
  keep_locally = false
}

resource "docker_image" "httpd" {
  name         = "${var.httpd_image_repository}:${var.httpd_image_tag}"
  keep_locally = false
}

resource "docker_image" "nginx" {
  name         = "${var.nginx_image_repository}:${var.nginx_image_tag}"
  keep_locally = false
}

resource "docker_container" "postgres" {
  name  = var.postgres_container_name
  image = docker_image.postgres.name
  restart = "unless-stopped"

  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]

  ports {
    internal = 5432
    external = var.postgres_host_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = var.postgres_volume_name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "httpd" {
  name  = var.httpd_container_name
  image = docker_image.httpd.name
  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.httpd_host_port
  }

  networks_advanced {
    name = var.network_name
  }
}

resource "docker_container" "nginx" {
  name  = var.nginx_container_name
  image = docker_image.nginx.name
  restart = "unless-stopped"

  depends_on = [
    docker_container.httpd,
    docker_container.postgres
  ]

  ports {
    internal = 80
    external = var.nginx_host_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = var.nginx_volume_name
    container_path = "/usr/share/nginx/html"
  }
}
