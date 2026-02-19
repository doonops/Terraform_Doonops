terraform {
  required_version = ">= 1.2"

  backend "s3" {
    bucket = "adarsh-tf-remote-state-2026-01"
    key    = "iam/terraform.tfstate"
    region = "ap-south-1"
  }
}