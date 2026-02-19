locals {
  name = "${var.cluster_name}-${var.environment}"

  tags = {
    Environment = var.environment
    Terraform   = "true"
    Project     = "EKS-DevOps"
  }
}
