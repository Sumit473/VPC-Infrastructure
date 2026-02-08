variable "vpc_id" {
  description = "Main VPC ID"
  type        = string
}

variable "instance_image" {
  description = "Amazon Instance Image"
  type        = string
}

variable "instance_type" {
  description = "Instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_subnet_ids" {
  description = "List of IDs of the public subnets"
  type        = list(string)
}
