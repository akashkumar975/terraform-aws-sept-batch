
resource "aws_instance" "dev_instance" {
  count   = var.env =="dev"? 1 : 0
  ami           = "ami-0376ec8eacdf70aae"
  instance_type = "t2.micro"
  
}

resource "aws_instance" "prod_instance" {
  count   = var.env =="prod" ? 1 : 0
  ami           = "ami-06e6b44dd2af20ed0"
  instance_type = "t2.medium"
  
}
variable "env" {
  
}
 
