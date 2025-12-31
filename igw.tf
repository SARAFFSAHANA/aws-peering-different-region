resource "aws_internet_gateway" "igw_r1" {
  provider = aws.region1
  vpc_id  = aws_vpc.vpc_region1.id

  tags = {
    Name = "igw-r1"
  }
}
resource "aws_internet_gateway" "igw_r2" {
  provider = aws.region2
  vpc_id  = aws_vpc.vpc_region2.id

  tags = {
    Name = "igw-r2"
  }
}