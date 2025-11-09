# provider "aws" {
#   region = "ap-south-1"
# }

# resource "aws_instance" "first_instance" {

  
#   ami           = "ami-0376ec8eacdf70aae"
#   instance_type = lookup(var.purpose,"extra-large","t2.small")
  
# }

# variable "purpose" {
#     type = map
#     default = {
#         "nano"="t2.nano"
#         "small"= "t2.small"
#         "medium"="t2.medium"
#         "large"= "t2.large"
         
#     }
  
# }