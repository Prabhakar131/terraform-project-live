provider "aws" {
  region = "ap-southeast-2"
}

module "webserver_cluster" {
  source = "../../../modules/services/webserver-cluster"
  cluster_name = "webservers-stage"
  db_remote_state_bucket = "akp-s3-bucket-terraform-ap-southeast-2"
  db_remote_state_key = "stage/data-storage/mysql/terraform.tfstate"
  instance_type = var.instance_type
  min_size = var.min_size
  max_size = var.max_size
}

// How can you add additional rules to a sg using resources method
// Adding a sg rule so that we can do some testing inbound
resource "aws_security_group_rule" "allow_testing_inbound" {
  type = "ingress"
  security_group_id = module.webserver_cluster.alb_security_group_id
  from_port = 12345
  to_port = 12345
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}



terraform {
  backend "s3" {
    
  }
}

// To initialise 
// Use terraform init -backend-config=../../backend.hcl
// Terraform apply