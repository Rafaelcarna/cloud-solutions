variable "region" {
  description = "Region that the resource will be create"
  default     = "us-east-1"
}

variable "name" {
  description = "Name of the VPC and EKS Cluster"
  default     = "k8s-rafael"
}

variable "eks_cluster_version" {
  description = "EKS Cluster version"
  default     = "1.31"
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  default     = "10.0.0.0/21"
}

variable "secondary_cidr_blocks" {
  description = "Secondary CIDR blocks to be attached to VPC"
  default     = ["100.0.0.0/16"]
}