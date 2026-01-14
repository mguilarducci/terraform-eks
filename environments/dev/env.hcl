# environments/dev/env.hcl - Dev environment variables

locals {
  environment = "dev"

  # VPC Configuration - UPDATE THESE VALUES
  vpc_id     = "vpc-xxxxxxxx"
  subnet_ids = ["subnet-xxxxxxxx", "subnet-yyyyyyyy"]

  # Node group sizing
  node_min_size     = 1
  node_max_size     = 3
  node_desired_size = 2

  # Instance types (defaults to t3.medium, t3a.medium in _envcommon)
}
