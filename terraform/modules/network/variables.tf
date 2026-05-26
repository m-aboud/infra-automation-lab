variable "name" {
  description = "Name prefix for all resources in this module."
  type        = string
}

variable "cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
  validation {
    condition     = can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block must be a valid IPv4 CIDR."
  }
}

variable "availability_zones" {
  description = "List of AZs to deploy public subnets into."
  type        = list(string)
  default     = ["a", "b", "c"]
}

variable "subnet_count" {
  description = "Number of public subnets to create. Set to 0 to skip during plan review."
  type        = number
  default     = 2
  validation {
    condition     = var.subnet_count >= 0 && var.subnet_count <= 6
    error_message = "subnet_count must be between 0 and 6."
  }
}

variable "tags" {
  description = "Common tags applied to every resource."
  type        = map(string)
  default     = {}
}

variable "region" {
  description = "AWS region (used to compose AZ names like us-east-1a)."
  type        = string
}
