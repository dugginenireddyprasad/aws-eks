# state.tf
terraform {
  backend "s3" {
    bucket = "s3awseks"
    key    = "eks/terraform.tfstate"
    region = "us-east-1"
  }
}
