terraform {
  required_version = ">= 1.2"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.92"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# App Bucket (Resource created via Terraform)
resource "aws_s3_bucket" "app_bucket" {
  bucket = var.app_bucket_name

  tags = {
    Name = "app-bucket"
  }
}

# Block public access (best practice)
resource "aws_s3_bucket_public_access_block" "app_bucket_block" {
  bucket                  = aws_s3_bucket.app_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
