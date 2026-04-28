provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "instances" {
  count         = 2
  ami           = "ami-0f58b397bc5c1f2e8" 
  instance_type = "t3.micro"

  tags = {
    Name = "ec2-ss"
  }
}

resource "aws_eip" "instance_eip" {
  count = 2

  domain = "vpc"

  tags = {
    Name = "eip-1"
  }
}

resource "aws_eip_association" "eip_assoc" {
  count = 2

  instance_id   = aws_instance.instances[count.index].id
  allocation_id = aws_eip.instance_eip[count.index].id
}