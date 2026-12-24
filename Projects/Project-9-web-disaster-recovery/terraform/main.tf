terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source       = "./modules/network"
  project_name = var.project_name
}

module "backup_bucket" {
  source       = "./modules/backup_bucket"
  project_name = var.project_name
}

module "gateway" {
  source        = "./modules/gateway"
  project_name  = var.project_name
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.subnet_a_id
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  admin_ip      = var.admin_ip
}

module "backends" {
  source            = "./modules/backends"
  project_name      = var.project_name
  vpc_id            = module.network.vpc_id
  subnet_a_id       = module.network.subnet_a_id
  subnet_b_id       = module.network.subnet_b_id
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  admin_ip          = var.admin_ip
  gateway_sg_id     = module.gateway.gateway_sg_id
  backup_bucket_arn = module.backup_bucket.bucket_arn
}
