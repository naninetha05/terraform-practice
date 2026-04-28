resource "aws_instance" "harsha" {
  ami = "ami-05d2d839d4f73aafb" 
   instance_type = "t3.micro"
   key_name = "terraform-key"
   tags = {
    Name =  "Cross"
   }
}

resource "aws_ebs_volume" "data" { 
    availability_zone = aws_instance.harsha.availability_zone
    size = 10
    tags = {
      Name = "data"
    }
    

}

# Attach Volume to EC2
resource "aws_volume_attachment" "data2" {
device_name = "/dev/sdh"
volume_id = aws_ebs_volume.data.id
instance_id = aws_instance.harsha.id

}

#cross reference happens (THIS is the core)
# volume_id = aws_ebs_volume.data.id
# instance_id = aws_instance.harsha.id