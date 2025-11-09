resource "aws_s3_bucket" "b" {
  bucket = "tf-demo-7777"
}
provider "aws" {
 
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 3.00.0"
    }
  }
}