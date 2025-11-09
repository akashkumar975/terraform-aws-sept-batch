resource "aws_instance" "web" {
    ami = var.ec2_values[1]
    instance_type =var.ec2_values[0]
}



variable "ec2_values" {
    type = list 
    default =["t3.medium","ami-0c55b159cbfafe1f0"]
}