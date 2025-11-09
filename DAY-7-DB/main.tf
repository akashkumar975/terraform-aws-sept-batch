# provider "aws" {
#   region = "us-east-1"  # Change as per your region
# }
# # Create a Security Group
# resource "aws_security_group" "web_sg" {
#   name        = "web-server-sg"
#   description = "Allow SSH and HTTP inbound traffic"
#   # Inbound rules (ingress)
#   ingress {
#     description = "Allow SSH"
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]  # Allow SSH from anywhere (use cautiously)
#   }
#   ingress {
#     description = "Allow HTTP"
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   # Outbound rules (egress)
#   egress {
#     description = "Allow all outbound traffic"
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   tags = {
#     Name = "web-server-sg"
#     Env  = "Dev"
#   }
# }

