resource "aws_eip" "CustomEIP" {
  domain = "vpc"
  tags = {
    Name = "CustomEIP"
  }
}