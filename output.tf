resource "aws_instance" "mahi" {
  ami = "ami-05d2d839d4f73aafb"
   instance_type = "t3.micro"
   key_name = "terraform-key"
   tags = {
    Name =  "output"
   }
}

resource "aws_ebs_volume" "data" {
    availability_zone = aws_instance.mahi.availability_zone
    size = 10
    tags = {
      Name = "data"
    }


}

# Attach Volume to EC2
resource "aws_volume_attachment" "data2" {
device_name = "/dev/sdh"
volume_id = aws_ebs_volume.data.id
instance_id = aws_instance.mahi.id

}

#outpts
output "instance_id" {
value = aws_instance.mahi
}

output "public_ip" {
  value = aws_instance.mahi.public_ip
}

output "volume_id" {
    value = aws_ebs_volume.data.id
}
