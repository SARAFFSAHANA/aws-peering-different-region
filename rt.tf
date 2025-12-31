resource "aws_default_route_table" "default_rt_r1" {
  provider               = aws.region1
  default_route_table_id = aws_vpc.vpc_region1.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_r1.id
  }

  tags = {
    Name = "vpc-r1-default-rt"
  }
}

resource "aws_default_route_table" "default_rt_r2" {
  provider               = aws.region2
  default_route_table_id = aws_vpc.vpc_region2.default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_r2.id
  }

  tags = {
    Name = "vpc-r2-default-rt"
  }
}
