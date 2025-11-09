  

resource "aws_instance" "web" {
  ami          =   var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "HelloWorld"
  }

}

variable "ami_id" {
  default = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {

}

