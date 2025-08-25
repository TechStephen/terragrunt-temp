include "accounts" {
  path = find_in_parent_folders("accounts.hcl")
}

terraform {
  source = "../../../Modules/IAM"
}

locals {
  account_name = path_basename()                # folder name (qa01, staging01, prod01…)
  account_id   = local.accounts[local.account_name]  # look up the ID from accounts.hcl
}


inputs = {
  role_name       = "TerraformExecutionRole"
  mgmt_account_id = local.accounts.mgmt_account_id
}

# Example: assume into one of the accounts 
generate "provider" {
  contents = <<EOF
  provider "aws" {
    region = "us-east-1"
    assume_role {
      role_arn = "arn:aws:iam::${local.account_id}:role/PermissionsBoundaryRole"
    }
  }
  EOF
}
