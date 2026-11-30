terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.74"
    }
  }
}

provider "aws" {
  region              = local.config.region
  allowed_account_ids = [local.config.account] # a plan with the wrong credentials stops here
  default_tags {
    tags = {
      env           = "shared"
      service       = "sk-iac-terraform"
      owner         = "sk-iac-terraform"
      "cost-center" = "sk-iac-terraform"
      "managed-by"  = "terraform"
    }
  }
}
