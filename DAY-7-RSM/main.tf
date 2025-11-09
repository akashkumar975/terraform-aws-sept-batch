terraform {
  backend "s3" {
    bucket       = "bucket-s3123234"
    key          = "backend12/check1.tfstate"
    region       = "ap-south-1"
  }
}
  provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "first_instance" {

  count =3
  ami           = "ami-0376ec8eacdf70aae"
  instance_type = "t2.micro"
  tags = {
    Name = var.instance_name[count.index]
  }

}

variable "instance_name" {
    type = list
    default = ["first_instance","second_instance","third_instance"]
  
} 

output "ami_name" {
    value = aws_instance.first_instance[*].tags.Name
}

output "ami_public_ip" {
    value = aws_instance.first_instance[*].public_ip
}

output "name_public_ip" {
    value = zipmap(aws_instance.first_instance[*].tags.Name,aws_instance.first_instance[*].public_ip)
}