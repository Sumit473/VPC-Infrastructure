variable "vpc_cidr" {
  description = "CIDR Block for main VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR Blocks for Public Subnets"
  type        = list(string)
}
