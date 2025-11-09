provider "aws" {
  region = "ap-south-1"
}
resource "tls_private_key" "rsa-4096-example" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
resource "local_file" "foo" {
  content  = tls_private_key.rsa-4096-example.private_key_pem
  filename = "demo_check.pem"
}
resource "aws_key_pair" "deployer" {
  key_name   = "check-key123987"
  public_key = tls_private_key.rsa-4096-example.public_key_openssh
}
resource "aws_security_group" "allow_ssh_http" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP inbound traffic"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "instance" {
  ami                         = "ami-0376ec8eacdf70aae"
  instance_type                = "t2.micro"
  key_name                     = aws_key_pair.deployer.key_name
  associate_public_ip_address   = true
  vpc_security_group_ids        = [aws_security_group.allow_ssh_http.id]
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file(local_file.foo.filename)
    host        = self.public_ip
  }
  provisioner "remote-exec" {
    inline = [
      "sleep 30",
      "sudo yum update -y",
      "sudo yum install nginx -y",
      "sudo systemctl start nginx"
    ]
  }
}
output "aws_instance_public_ip" {
  value = aws_instance.instance.public_ip
}
