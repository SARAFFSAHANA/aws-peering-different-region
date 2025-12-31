resource "aws_subnet" "subnet_r1" {
  provider   = aws.region1
  vpc_id    = aws_vpc.vpc_region1.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"
}

resource "aws_subnet" "subnet_r2" {
  provider   = aws.region2
  vpc_id    = aws_vpc.vpc_region2.id
  cidr_block = "10.1.1.0/24"
  availability_zone = "us-west-2a"
}
