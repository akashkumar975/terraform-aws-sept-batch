resource "aws_instance" "web" {
  ami           = var.ec2_values.ami_id 
  instance_type = var.ec2_values.instance_type


}

variable "instance_type" {
  type    = string 
  default = "t2.micro"
}

variable "ami_id" {
  type    = string
  default = "ami-0c55b159cbfafe1f0"
}

variable "ec2_values" {
    type = map
    default =  {
        "instance_type" = "t2.micro",
        "ami_id"        = "ami-0c55b159cbfafe1f0"

    }
}