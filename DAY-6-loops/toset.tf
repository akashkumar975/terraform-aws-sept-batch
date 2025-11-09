# provider "aws" {
#   region = "ap-south-1"
# }

# resource "aws_instance" "instance12"{
#     for_each = toset(var.ec_size123)
#     ami           = "ami-0376ec8eacdf70aae"
#     instaAAnce_type = each.value
# } 

# variable "ec_size123" {
#     type=list
#     default = ["t2.micro","t2.nano","t2.small"]
  
# }