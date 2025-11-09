provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "instance" {
  ami           = "ami-0376ec8eacdf70aae"
  instance_type = "t2.micro"
  key_name = aws_key_pair.deployer.key_name
  connection {
      type = "ssh"
      user="ec2-user"
      private_key = file(local_file.foo.filename)
      host=self.public_ip
    }
  provisioner "local-exec" {
    command = "echo ${aws_instance.instance.private_ip} >> ec2_output.txt"
  }
}
resource "aws_key_pair" "deployer" {
  key_name   = "check-keylp"
  public_key = tls_private_key.rsa-4096-example.public_key_openssh
}
resource "tls_private_key" "rsa-4096-example" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
resource "local_file" "foo"{
  content = tls_private_key.rsa-4096-example.private_key_pem
  filename = "demo_check.pem"
}
output "aws_instance"{
  value=aws_instance.instance
}
