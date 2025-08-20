variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

data "aws_vpc" "GetVpc" {
  filter {
    name   = "tag:Name"
    values = ["CustomVPC"]
  }
}

data "aws_internet_gateway" "GetIGW" {
  filter {
    name   = "tag:Name"
    values = ["IGW"]
  }
}

data "aws_subnet" "GetPublicSubnet1" {
  filter {
    name   = "tag:Name"
    values = ["PublicSubnet1"]
  }
}