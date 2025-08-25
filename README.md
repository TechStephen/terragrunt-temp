# Terragrunt Multi-Account Async Provisioning Template

This repository demonstrates how to use **Terragrunt** to provision infrastructure **asynchronously across multiple AWS accounts**.  

It is not tied to any one workload (e.g. IAM, VPCs, ECS) — the example here provisions an **IAM role**, but the same pattern works for any Terraform module.

---

## 🎯 What This Repo Shows

- How to **store account IDs centrally** (`accounts.hcl`)
- How to **consume those accounts** in Terragrunt
- How to **assume into each account** using a trust role
- How to run **`terragrunt run-all`** to provision resources in parallel across accounts
- How to keep everything **DRY** (don’t repeat yourself)

---

## 📂 Repository Layout

live/
├── accounts.hcl # Central account inventory (all account IDs)
├── _env/
│ └── terragrunt.hcl # Shared Terragrunt template
├── qa01/
│ └── terragrunt.hcl # Pointer to shared template
├── staging01/
│ └── terragrunt.hcl
└── prod01/
└── terragrunt.hcl
modules/
└── iam/
└── main.tf # Example IAM role module


---

## 🏗 How It Works

### 1. Accounts Inventory

`live/accounts.hcl` stores all account IDs in one place:

```hcl
locals {
  accounts = {
    mgmt_account_id = "999999999999"
    qa01      = "111111111111"
    staging01 = "222222222221"
    prod01    = "333333333331"
  }
}
```

---
 
### 2. Shared Terragrunt Template

`live/terragrunt.hcl` contains the common logic reused by all accounts:

---

## 3. For Each Folder Have Pointer Folders

Each account folder is minimal and just includes the shared template:

# live/qa01/terragrunt.hcl
include { path = find_in_parent_folders("_env/terragrunt.hcl") }

The folder name drives which account ID is used.

---

## 4. In this example IAM Policies

Located at modules/iam/main.tf:

# Imports variables from main terragrunt.hcl file
variable "role_name" {}
variable "mgmt_account_id" {}
