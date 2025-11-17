provider "aws" {
  region = "ap-southeast-2"
}

module "data-storage_mysql" {
  source = "../../../modules/data-storage/mysql"
  cluster_name = "stage"
  db_username = var.db_username
  db_password = var.db_password
  allocated_storage = var.allocated_storage
  instance_class = var.instance_class
}

terraform {
  backend "s3" {  
  }
}