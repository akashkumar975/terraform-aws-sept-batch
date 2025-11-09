resource "aws_instance" "example" {
  ami           = "ami-02f97949d306b597a"
  instance_type = "t3.micro"


}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 3.00.0"
    }
  }
}