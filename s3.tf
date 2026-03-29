terraform {
  backend "s3" {
    bucket         = "my-terraform-state-durai-lab-unique-id" # Must match your bucket ID
    key            = "global/s3/terraform.tfstate"
    region         = "eu-north-1"             # The region you are using
    dynamodb_table = "terraform-state-locking"
    encrypt        = true
  }
}
resource "aws_s3_bucket" "terraform_state" {
  bucket        = "my-terraform-state-durai-lab-unique-id" # CHANGE THIS to something unique!
  force_destroy = true 
}

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-state-locking"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
