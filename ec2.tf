resource "aws_instance" "ec2_r1" {
  provider      = aws.region1
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2" # us-east-1 Amazon Linux 2
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.subnet_r1.id
  vpc_security_group_ids = [aws_security_group.sg_r1.id]
  associate_public_ip_address = true
  depends_on = [ aws_security_group.sg_r1 ]

  tags = {
    Name = "ec2-region1"
  }
}
resource "aws_instance" "ec2_r2" {
  provider      = aws.region2
  ami           = "ami-0892d3c7ee96c0bf7" # us-west-2 Amazon Linux 2
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.subnet_r2.id
  vpc_security_group_ids = [aws_security_group.sg_r2.id]
  associate_public_ip_address = true
  depends_on = [ aws_security_group.sg_r2 ]

  tags = {
    Name = "ec2-region2"
  }
}

