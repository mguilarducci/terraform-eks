# environments/prod/env.hcl - Prod environment variables

locals {
  environment = "prod"

  # VPC Configuration - UPDATE THESE VALUES
  vpc_id     = "vpc-yyyyyyyy"
  subnet_ids = ["subnet-aaaaaaaa", "subnet-bbbbbbbb", "subnet-cccccccc"]

  # Node group sizing (larger for prod)
  node_min_size     = 2
  node_max_size     = 5
  node_desired_size = 3

  # Additional instance type for prod
  instance_types = ["t3.medium", "t3a.medium", "t3.large"]
}
