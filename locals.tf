locals {
  name   = var.name
  region = var.region
  private_subnets = [for k, v in local.azs : cidrsubnet(var.vpc_cidr, 3, k)]
  public_subnets = [for k, v in local.azs : cidrsubnet(var.vpc_cidr, 5, k + 8)]
  secondary_ip_range_private_subnets = [for k, v in local.azs : cidrsubnet(element(var.secondary_cidr_blocks, 0), 1, k)] 
  azs    = slice(data.aws_availability_zones.available.names, 0, 2)
  tags = {
    rafael_demo = local.name
    Terraform = true
  }
}
