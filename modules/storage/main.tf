resource "docker_volume" "postgres_data" {
  name = var.postgres_volume_name

}

resource "docker_volume" "nginx_config" {
  name = var.nginx_volume_name

}
