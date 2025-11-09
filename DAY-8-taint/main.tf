        
    resource "aws_instance" "instance_name" {
    count =3
    ami           = "ami-0376ec8eacdf70aae"
    instance_type = "t2.nano"
    tags = {
        Name = var.instance_name[count.index]
    }
    
}
variable "instance_name" {
    type=list
    default = ["first_instance","second_instance","third_instance"]
}

provider "aws" {
  region = "ap-south-1"
}
       
