terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "web_servers" {
  for_each = var.web_servers
  
  source = "./modules/web_server"
  
  name_suffix    = each.value.name_suffix
  ami            = var.instance_ami
  instance_type  = var.instance_type
  key_name       = var.key_pair_name
  db_password    = var.db_password
}