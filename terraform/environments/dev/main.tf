terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }

  # Uncomment & customise to enable remote state.
  # backend "s3" {
  #   bucket         = "my-tf-state-bucket"
  #   key            = "infra-lab/dev/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "tf-state-lock"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project     = "infra-automation-lab"
      Environment = "dev"
      Owner       = "mohammedabood"
      ManagedBy   = "terraform"
    }
  }
}

variable "region" {
  type    = string
  default = "us-east-1"
}

module "network" {
  source = "../../modules/network"

  name         = "infra-lab-dev"
  region       = var.region
  cidr_block   = "10.10.0.0/16"
  subnet_count = 2

  tags = {
    Environment = "dev"
  }
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}
