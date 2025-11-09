 provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "first_instance" {

  for_each=    var.aws_details
  ami           = each.value
  instance_type = each.key
  
}


variable "aws_details" {
    type =map
    default = {
        "t2.micro"= "ami-0376ec8eacdf70aae"
        "t2.nano"=  "ami-06e6b44dd2af20ed0"
        "t2.small" = "ami-0fdea1353c525c182"
    }
}