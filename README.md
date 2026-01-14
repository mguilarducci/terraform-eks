# EKS Cluster with Terragrunt

Terragrunt-based EKS cluster configuration with dev/prod environments.

## Prerequisites

- AWS CLI configured
- Terraform >= 1.5
- Terragrunt >= 0.50
- kubectl

## Structure

```
.
├── terragrunt.hcl              # Root config (backend, provider)
├── common.hcl                  # Shared variables
└── environments/
    ├── _envcommon/
    │   └── eks.hcl             # Shared EKS config
    ├── dev/
    │   ├── env.hcl             # Dev-specific variables
    │   └── eks/
    │       └── terragrunt.hcl
    └── prod/
        ├── env.hcl             # Prod-specific variables
        └── eks/
            └── terragrunt.hcl
```

## Configuration

Before deploying, update the VPC configuration in each environment:

**environments/dev/env.hcl:**
```hcl
vpc_id     = "vpc-YOUR-DEV-VPC-ID"
subnet_ids = ["subnet-xxx", "subnet-yyy"]
```

**environments/prod/env.hcl:**
```hcl
vpc_id     = "vpc-YOUR-PROD-VPC-ID"
subnet_ids = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
```

## Deployment

```bash
# Deploy dev environment
cd environments/dev/eks
terragrunt init
terragrunt plan
terragrunt apply

# Deploy prod environment
cd environments/prod/eks
terragrunt init
terragrunt plan
terragrunt apply
```

## Accessing the Cluster

The EKS API endpoint is private-only. Access requires VPC connectivity:

1. **SSM Session Manager** - Connect to a bastion host
2. **VPN/Direct Connect** - Corporate network access
3. **Cloud9 in VPC** - AWS IDE

```bash
aws eks update-kubeconfig --name eks-cluster-dev --region us-east-1
kubectl get nodes
```

## Destroy

```bash
cd environments/dev/eks
terragrunt destroy
```
