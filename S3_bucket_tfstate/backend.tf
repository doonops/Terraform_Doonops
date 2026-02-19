terraform {
  backend "s3" {
    bucket         = "adarsh-tf-remote-state-2026-01"
    key            = "env/dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}