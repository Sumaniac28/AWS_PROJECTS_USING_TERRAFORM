variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "AWS_REGION" {
  default = "us-east-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_vpc" "GetVPC" {
  filter {
    name   = "tag:Name"
    values = ["CustomVPC"]
  }
}

data "aws_subnets" "GetSubnet" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.GetVPC.id]
  }
  filter {
    name   = "tag:type"
    values = ["Public"]
  }
}