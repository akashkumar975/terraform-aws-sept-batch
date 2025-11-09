# resource "aws_instance" "web" {
#   count = length(var.inst_type)
#   ami           = "ami-06e6b44dd2af20ed0"
#   instance_type =  var.inst_type[count.index]

# }

# variable "inst_type"  {
#     type = list
#     default = ["t3.micro","t2.medium","t2.nano"]
# }
    