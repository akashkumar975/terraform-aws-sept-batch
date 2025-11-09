# provider "aws" {
#   region = "ap-south-1"
# }

# resource "aws_instance" "first_instance" {

  
#   ami           = element(var.image_ec2,0)
#   instance_type = element(var.ins_type,1)
  
# }

# variable "image_ec2"{                                                                                                                                                                                                                                                                                            
#     type =list
#     default = ["ami-0376ec8eacdf70aae","ami-06e6b44dd2af20ed0"]
# }

# variable "ins_type" {
#     type=list
#     default =["t2.micro","t2.nano"]
  
# }
