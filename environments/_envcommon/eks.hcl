# environments/_envcommon/eks.hcl - Shared EKS configuration

terraform {
  source = "tfr:///terraform-aws-modules/eks/aws?version=21.14.0"
}

locals {
  common_vars = read_terragrunt_config(find_in_parent_folders("common.hcl"))
  env_vars    = read_terragrunt_config(find_in_parent_folders("env.hcl"))

  region      = local.common_vars.locals.region
  project     = local.common_vars.locals.project
  environment = local.env_vars.locals.environment

  vpc_id     = local.env_vars.locals.vpc_id
  subnet_ids = local.env_vars.locals.subnet_ids

  cluster_name = "${local.project}-${local.environment}"

  node_min_size     = local.env_vars.locals.node_min_size
  node_max_size     = local.env_vars.locals.node_max_size
  node_desired_size = local.env_vars.locals.node_desired_size
  instance_types    = try(local.env_vars.locals.instance_types, ["t3.medium", "t3a.medium"])
}

inputs = {
  cluster_name    = local.cluster_name
  cluster_version = "1.34"

  vpc_id     = local.vpc_id
  subnet_ids = local.subnet_ids

  # Private endpoint only
  cluster_endpoint_private_access = true
  cluster_endpoint_public_access  = false

  # Authentication
  authentication_mode                         = "API_AND_CONFIG_MAP"
  enable_cluster_creator_admin_permissions    = true

  # IRSA
  enable_irsa = true

  # EKS Managed Node Group
  eks_managed_node_groups = {
    spot-nodes = {
      name           = "spot-nodes"
      instance_types = local.instance_types
      capacity_type  = "SPOT"

      min_size     = local.node_min_size
      max_size     = local.node_max_size
      desired_size = local.node_desired_size

      # AL2023 required for K8s 1.34 (no AL2 AMI available)
      ami_type = "AL2023_x86_64_STANDARD"
    }
  }

  # Essential add-ons
  cluster_addons = {
    coredns = {
      most_recent = true
    }
    kube-proxy = {
      most_recent = true
    }
    vpc-cni = {
      most_recent = true
    }
  }

  tags = merge(local.common_vars.locals.default_tags, {
    Environment = local.environment
  })
}
