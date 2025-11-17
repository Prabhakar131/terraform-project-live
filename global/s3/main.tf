provider "aws" {
  region = "ap-southeast-2"
}

/* 
Defining a s3 bucket and dynamodb to store the tfstate file securely
(1)Reason
 - S3 is encrypted by default and can define access permissions so no one can access
 - Can have versioning to see changes to file and rollback easily
 - Can have locking via dynamodb so that only one person is accessing at any point in time
 (2) Structure
- S3 resource definition
- S3 bucket versioning definition
- S3 Encryption definition
- S3 Public Access Block Definition
- DynamoDB table defintion for locking
- Outputs:
  - s3 bucket name
  - dynamodb table 
  (3) Bash commands - To create backend
  - cd to terraform-project/global/s3
  - terraform init
  - terraform apply

  (4) To create backend for each separate folder
  - cd to the specific folder
  - terraform init -backend-config=backend.hcl
*/

// S3 Definition
// bucket 

resource "aws_s3_bucket" "terraform_state" {
    bucket = "akp-s3-bucket-terraform-ap-southeast-2"
}

// S3 Versioning
// bucket,versioning_configuration(status)

resource "aws_s3_bucket_versioning" "enabled" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

// S3 Encryption
//bucket,rule(apply_server_side_encryption_by_default(sse_algorithm))

resource "aws_s3_bucket_server_side_encryption_configuration" "default" {
  bucket = aws_s3_bucket.terraform_state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

// S3 Public Access Block
// bucket,block_public_acls,block_public_policy,ignore_public_acls,restrict_public_buckets

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.terraform_state.id
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}


// Dynamodb table - Locking
// name,billing_mode,hash_key,attribute(name,type)

resource "aws_dynamodb_table" "terraform_locks" {
  name = "terraform-up-and-running-locks-akp"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
