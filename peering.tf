resource "aws_vpc_peering_connection" "peer" {
  provider    = aws.region1
  vpc_id      = aws_vpc.vpc_region1.id
  peer_vpc_id = aws_vpc.vpc_region2.id
  peer_region = "us-west-2"

  tags = {
    Name = "r1-to-r2"
  }
}
resource "aws_vpc_peering_connection_accepter" "peer_accept" {
  provider                  = aws.region2
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
  auto_accept               = true
}

