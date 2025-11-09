variable "instance_type123" {
    type = map
    default = {
        default = "t2.nano"
        dev = "t2.micro"
        prod = "t2.large"
    }
}



resource "aws_instance" "instance" {
  ami           = "ami-0376ec8eacdf70aae"
  instance_type = lookup(var.instance_type123,terraform.workspace)
  
}
 

 provider "aws" {
  region = "ap-south-1"
}
      