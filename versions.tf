# ---------------------------------------------------------------------------
# Version contract of the infrastructure foundation.
# ---------------------------------------------------------------------------

terraform {
  # 1.10.0 is the floor because `backend.tf` sets `use_lockfile` (S3 native
  # state locking), introduced in 1.10. It also covers 1.9's `validation`
  # rules that reference other variables, which `variables.tf` uses to ensure
  # the public subnet CIDR fits inside the VPC CIDR.
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
