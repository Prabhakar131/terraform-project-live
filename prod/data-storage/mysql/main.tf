provider "aws" {
   region = "ap-southeast-2"
}

module "data_storage-mysql" {
  source = "../../../modules/data-storage/mysql"
  cluster_name = "prod"
  db_username = var.db_username
  db_password = var.db_password
  allocated_storage = var.allocated_storage
  instance_class = var.instance_class
}




terraform {
  backend "s3" {
    
  }
}