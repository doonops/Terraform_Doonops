variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

variable "app_bucket_name" {
  description = "S3 bucket name for application (must be globally unique)"
  type        = string
}
