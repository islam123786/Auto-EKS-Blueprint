
# EKS cluster in Auto Mode
module "eks" {
    source  = "terraform-aws-modules/eks/aws"
    version = "~> 20.31"

    cluster_name    = var.cluster_name
    cluster_version = "1.33"

    vpc_id     = module.vpc.vpc_id
    subnet_ids = module.vpc.private_subnets

    # Cluster access configuration
    cluster_endpoint_public_access           = true
    cluster_endpoint_private_access          = true
    enable_cluster_creator_admin_permissions = true
    create_cloudwatch_log_group = false

    cluster_compute_config = {
        enabled = true
        node_pools = ["general-purpose"]
    }
    depends_on = [module.vpc]
}