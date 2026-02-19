variable "region" {
  default = "ap-south-1"
}

variable "cluster_name" {
  default = "devops-eks"
}

variable "environment" {
  default = "dev"
}

variable "node_instance_type" {
  default = "t3.micro"
}

variable "desired_size" {
  default = 2
}
