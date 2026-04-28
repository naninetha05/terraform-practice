resource "aws_instance" "Terra" {
  ami = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"
  tags = {
    Name = "terraform-1"
  }
}

resource "aws_instance" "Terra-2" {
  ami = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"
  tags = {
    Name = "terraform-2"
  }
}

resource "aws_ebs_volume" "terra-volume" {
    encrypted = true
    availability_zone = "ap-south-1a"
 size              = 10
tags = {
  Name = "terraform-learning"
}
  
}

resource "aws_volume_attachment" "terra-volume" {
    device_name = "/dev/sdh"
    instance_id = aws_instance.Terra.id
    volume_id = aws_ebs_volume.terra-volume.id
}

output "terra-public" {
  value = aws_instance.Terra.public_ip
}