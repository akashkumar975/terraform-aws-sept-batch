module "ec2" {
    source = "git::https://github.com/akashkumar975/aws-demo1.git"
      ec2_details = {
    ec2_ami       = "ami-0376ec8eacdf70aae"
    instance_name = "t2.nano"
    key_pair_name = "demo_module_kp"
  }
}

terraform {
  backend "s3" {
    bucket = "bucket-s3123234"
    key    = "backend12/ec2-demo.tfstate"

    region = "ap-south-1"

  }
}
provider "aws" {
  region = "ap-south-1"
}

module "s3" {}
module "vpc" {}
module "iam" {}
module "rds" {}