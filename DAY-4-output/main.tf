provider "aws" {
  region = "ap-south-1"
}


resource "aws_instance" "first_instance" {
  ami           = "ami-0b08bfc6ff7069aff"
  instance_type = "t3.micro"
}


output "ec2_public_ip" {
  value = aws_instance.first_instance.public_ip
}

output "ec2_output" {
  value = aws_instance.first_instance.ami
}

output "ec_o-p"{
    value = {
        ec2_public_ip=aws_instance.first_instance.public_ip
        ec2_ami =aws_instance.first_instance.ami
    }
}