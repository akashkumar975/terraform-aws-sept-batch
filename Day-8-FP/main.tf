provider "aws" {
  region = "ap-south-1"
}

# Generate private key
resource "tls_private_key" "rsa-4096-example" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Store private key locally
resource "local_file" "foo" {
  content  = tls_private_key.rsa-4096-example.private_key_pem
  filename = "demo_check.pem"
}

# Create key pair in AWS
resource "aws_key_pair" "deployer" {
  key_name   = "check-keyik1212"
  public_key = tls_private_key.rsa-4096-example.public_key_openssh
}

# Security Group (allow SSH & HTTP)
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

# EC2 Instance
resource "aws_instance" "instance" {
  ami                         = "ami-0376ec8eacdf70aae"
  instance_type                = "t2.micro"
  key_name                     = aws_key_pair.deployer.key_name
  associate_public_ip_address   = true
  vpc_security_group_ids        = [aws_security_group.allow_ssh_http.id]

  # SSH Connection Settings
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file(local_file.foo.filename)
    host        = self.public_ip
  }

  # 🟢 File Provisioner (Copy "abc" file to EC2)
  provisioner "file" {
    source      = "abc.txt"                 # Local file path
    destination = "/home/ec2-user/abc.txt"  # Remote file path
  }

}

# Output Public IP
output "aws_instance_public_ip" {
  value = aws_instance.instance.public_ip
}

