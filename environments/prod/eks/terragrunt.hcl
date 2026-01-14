# environments/prod/eks/terragrunt.hcl

include "root" {
  path = find_in_parent_folders("terragrunt.hcl")
}

include "eks" {
  path   = "${dirname(find_in_parent_folders("terragrunt.hcl"))}/environments/_envcommon/eks.hcl"
  expose = true
}
