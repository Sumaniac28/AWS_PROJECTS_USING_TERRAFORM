variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "AWS_REGION" {
  default = "us-east-1"
}

data "aws_vpc" "GetVPC" {
  filter {
    name   = "tag:Name"
    values = ["CustomVPC"]
  }
}

data "aws_subnets" "GetPublicSubnet" {
  filter {
    name   = "tag:Name"
    values = ["PublicSubnet1"]
  }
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

variable "ami" {
  type = map(any)
  default = {
    us-east-1 = "ami-0c55b159cbfafe1f0"
    us-west-2 = "ami-0a887e401f7654935"
  }
  description = "Deprecated: AMI IDs by region. Use data.aws_ami.amazon_linux.id instead"
}