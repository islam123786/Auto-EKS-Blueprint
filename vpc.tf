data "aws_availability_zones" "available" {}

# Create VPC
module "vpc" {
    source  = "terraform-aws-modules/vpc/aws"
    version = "5.0.0"

    name = "eks-vpc"
    cidr = var.vpc_cidr

    azs             = slice(data.aws_availability_zones.available.names, 0, 2)
    public_subnets  = ["10.0.1.0/24","10.0.2.0/24"]
    private_subnets = ["10.0.3.0/24","10.0.4.0/24"]

    # NAT Gateway configuration
    enable_nat_gateway = true
    single_nat_gateway = true

    # Internet Gateway
    create_igw = true

    # DNS configuration
    enable_dns_hostnames = true
    enable_dns_support   = true

    # EKS tags
    public_subnet_tags = {
        "kubernetes.io/role/elb" = "1"
    }
    
    private_subnet_tags = {
        "kubernetes.io/role/internal-elb" = "1"
    }
}
