resource "aws_instance" "harsha" {
    ami = "ami-05d2d839d4f73aafb"
    instance_type = "t3.micro"
    key_name = "terraform-key"
    availability_zone = "ap-south-1a"
    vpc_security_group_ids = [aws_security_group.mahendra.id]

    tags = {
      "Name" = "Harsha-instance"
    }
}

resource "aws_security_group" "mahendra" {
  name        = "mahendra"
   description = "SSH access"
  vpc_id      = aws_vpc.gojo_vpc.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mahendra-sec-grp"
  }
}