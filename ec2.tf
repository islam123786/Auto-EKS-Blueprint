resource "aws_key_pair" "my_local_key" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

#Create Security Group with ingress & egress rules
module "security_group" {
    source  = "terraform-aws-modules/security-group/aws"
    version = "~> 5.1"

    name        = "default-vpc-ec2-sg"
    description = "Allow SSH and HTTP in default VPC"
    vpc_id      = module.vpc.vpc_id

    ingress_with_cidr_blocks = [
        {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        description = "Allow SSH"
        cidr_blocks = "0.0.0.0/0"
        },
        {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        description = "Allow HTTP"
        cidr_blocks = "0.0.0.0/0"
        }
    ]

    egress_with_cidr_blocks = [
        {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        description = "Allow all outbound traffic"
        cidr_blocks = "0.0.0.0/0"
        }
    ]

    tags = {
        Name        = "default-vpc-sg"
        Environment = "dev"
    }
}

#Create EC2 instance in default subnet
module "ec2" {
    source  = "terraform-aws-modules/ec2-instance/aws"
    version = "~> 5.6"

    name = "Master-EC2"

    ami                    = var.ami_id
    instance_type          = var.instance_type
    subnet_id              = module.vpc.public_subnets[0]
    vpc_security_group_ids = [module.security_group.security_group_id]
    key_name               = aws_key_pair.my_local_key.key_name
    associate_public_ip_address = true

   
        root_block_device = [
        {
            volume_size           = 20
            volume_type           = "gp3"
            delete_on_termination = true
            encrypted             = true
        }
    ]

    user_data = file("${path.module}/tools-install.sh")


    tags = {
        Name        = "Master-EC2"
        Environment = "dev"
    }
}