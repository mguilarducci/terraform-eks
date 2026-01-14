# common.hcl - Shared variables across all environments

locals {
  region  = "us-east-1"
  project = "eks-cluster"

  default_tags = {
    ManagedBy = "terragrunt"
    Project   = "eks-cluster"
  }
}
