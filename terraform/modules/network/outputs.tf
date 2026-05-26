output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the created VPC."
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "List of public subnet IDs."
  value       = aws_subnet.public[*].id
}

output "internet_gateway_id" {
  description = "ID of the IGW (null when subnet_count = 0)."
  value       = try(aws_internet_gateway.this[0].id, null)
}
