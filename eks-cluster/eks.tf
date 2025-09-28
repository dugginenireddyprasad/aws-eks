module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "~> 21.0"
  name    = var.cluster_name
  kubernetes_version = var.cluster_version
  vpc_id          = data.aws_vpc.my_vpc.id
  subnet_ids = [for s in data.aws_subnet.public : s.id]
  enable_irsa     = true
  eks_managed_node_groups = {
    default = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      instance_types = ["t3.medium"]
      min_size       = 2
      max_size       = 10
      desired_size   = 2

    }
  }

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}
