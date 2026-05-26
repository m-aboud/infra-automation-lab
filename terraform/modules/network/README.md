# `network` module

Reusable AWS VPC + public subnets.

## Usage

```hcl
module "network" {
  source = "../../modules/network"

  name         = "infra-lab-dev"
  region       = "us-east-1"
  cidr_block   = "10.10.0.0/16"
  subnet_count = 2

  tags = {
    Environment = "dev"
  }
}
```

## Inputs

| Name | Type | Default | Description |
|---|---|---|---|
| `name` | string | — | Name prefix for all resources |
| `region` | string | — | AWS region (used to build AZ names) |
| `cidr_block` | string | `10.0.0.0/16` | VPC CIDR |
| `subnet_count` | number | `2` | Public subnets (0 = skip; valid 0-6) |
| `availability_zones` | list(string) | `["a","b","c"]` | AZ suffixes |
| `tags` | map(string) | `{}` | Extra tags |

## Outputs

| Name | Description |
|---|---|
| `vpc_id` | VPC ID |
| `vpc_cidr_block` | VPC CIDR |
| `public_subnet_ids` | Public subnet IDs |
| `internet_gateway_id` | IGW ID (null if `subnet_count = 0`) |
