terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws",
      version = "6.31.0"
    }
  }
  backend "s3" {
    bucket = "sumit-remote-backend"
    key    = "vpc_s3_network/terraform.tfstate"
    region = "eu-north-1"
  }
}
