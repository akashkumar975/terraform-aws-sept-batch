module "ec2" {
  source = "../.."
  ec2_details = {
    ec2_ami       = "ami-0376ec8eacdf70aae"
    instance_name = "t2.nano"
    key_pair_name = "demo_kp"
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


