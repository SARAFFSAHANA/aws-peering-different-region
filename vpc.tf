resource "aws_vpc" "vpc_region1" {
  provider   = aws.region1
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "vpc-region-1"
  }
}

resource "aws_vpc" "vpc_region2" {
  provider   = aws.region2
  cidr_block = "10.1.0.0/16"

  tags = {
    Name = "vpc-region-2"
  }
}
