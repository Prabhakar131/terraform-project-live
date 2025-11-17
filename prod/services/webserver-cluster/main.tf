provider "aws" {
  region = "ap-southeast-2"
}

module "webserver_cluster" {
  source = "../../../modules/services/webserver-cluster"
  cluster_name = "webservers-prod"
  db_remote_state_bucket = "akp-s3-bucket-terraform-ap-southeast-2"
  db_remote_state_key = "prod/services/webserver-cluster/terraform.tfstate"
  instance_type = var.instance_type
  min_size = var.min_size
  max_size = var.max_size
}

terraform {
  backend "s3" {
    
  }
}
// To initialise 
// Use terraform init -backend-config=../../backend.hcl
// Terraform apply