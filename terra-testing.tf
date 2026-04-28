


resource "aws_instance" "copie" {
    instance_type = "t3.micro"
  ami = "ami-05d2d839d4f73aafb"
  key_name = "terraform-key"
  tags = {
    Name = tester
  }
  
}

resource "aws_ebs_volume" "tester" {
     encrypted = true
    availability_zone = "ap-south-1a"
    size    = 10
tags =  {
  Name = tester
  
}
}  