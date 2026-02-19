locals {
  naming_prefix = "${var.project}-${var.environment}"
  network_name  = "${local.naming_prefix}-network"
  postgres_volume_name = "${local.naming_prefix}-postgres-data"
  nginx_volume_name     = "${local.naming_prefix}-nginx-config"
  postgres_container_name = "${local.naming_prefix}-postgres"
  httpd_container_name     = "${local.naming_prefix}-api"
  nginx_container_name     = "${local.naming_prefix}-nginx"
}

module "networking" {
  source       = "./modules/networking"
  project      = var.project
  environment  = var.environment
  network_name = local.network_name
  driver       = var.network_driver
}

module "storage" {
  source               = "./modules/storage"
  project              = var.project
  environment          = var.environment
  postgres_volume_name = local.postgres_volume_name
  nginx_volume_name    = local.nginx_volume_name
}

module "compute" {
  source                    = "./modules/compute"
  project                   = var.project
  environment               = var.environment
  network_name              = module.networking.network_name
  nginx_image_repository    = var.nginx_image_repository
  nginx_image_tag           = var.nginx_image_tag
  nginx_container_name      = local.nginx_container_name
  nginx_host_port           = var.nginx_host_port
  nginx_volume_name         = module.storage.nginx_volume_name

  httpd_image_repository    = var.httpd_image_repository
  httpd_image_tag           = var.httpd_image_tag
  httpd_container_name      = local.httpd_container_name
  httpd_host_port           = var.httpd_host_port

  postgres_image_repository = var.postgres_image_repository
  postgres_image_tag        = var.postgres_image_tag
  postgres_container_name   = local.postgres_container_name
  postgres_host_port        = var.postgres_host_port
  postgres_db               = var.postgres_db
  postgres_user             = var.postgres_user
  postgres_password         = var.postgres_password
  postgres_volume_name      = module.storage.postgres_volume_name
}
