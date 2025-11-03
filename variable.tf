variable "region" {
    description = "AWS region"
    type        = string
    default     = "ap-south-1"
}

variable "cluster_name" {
    description = "EKS cluster name"
    type        = string
    default     = "eks-automode"
}

variable "vpc_cidr" {
    description = "CIDR block for the VPC"
    type        = string
    default     = "10.0.0.0/16"
}

variable "argocd_namespace" {
    description = "argocd namespace"
    type        = string
    default     = "argocd"
}

variable "key_name" {
    description = "Name for the EC2 key pair"
    type        = string
    default     = "master-key"
}

variable "public_key_path" {
    description = "Path to your public SSH key (e.g., ~/.ssh/id_rsa.pub)"
    type        = string
    default     = "./master-key.pub"
}

variable "instance_type" {
    description = "EC2 instance type"
    type        = string
    default     = "t3.micro"
}

variable "ami_id" {
    description = "AMI ID for the EC2 instance (Amazon Linux 2)"
    type        = string
    default     = "ami-01760eea5c574eb86" //"ami-02b8269d5e85954ef" - Ubuntu
}


#Monitoring
variable "prometheus_namespace" {
  type    = string
  default = "monitoring"
}
