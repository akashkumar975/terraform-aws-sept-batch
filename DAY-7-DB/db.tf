
provider "aws" {
  region = "ap-south-1"
}

# Security Group with dynamic ingress & egress
resource "aws_security_group" "allow_tls" {
  name        = "webserver1"
  description = "Allow TLS inbound and outbound traffic"

  # Dynamic ingress rule
  dynamic "ingress" {
    for_each = var.nsg_rules
    content {
      description = "Inbound rule"
      from_port   = ingress.value["from_port"]
      to_port     = ingress.value["to_port"]
      protocol    = ingress.value["protocol"]
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  # Dynamic egress rule
  dynamic "egress" {
    for_each = var.egress_rules
    content {
      description = "Outbound rule"
      from_port   = egress.value["from_port"]
      to_port     = egress.value["to_port"]
      protocol    = egress.value["protocol"]
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  tags = {
    Name = "webserver1"
    Env  = "Dev"
  }
}

# Ingress rules variable
variable "nsg_rules" {
  type = list(object({
    from_port = number
    to_port   = number
    protocol  = string
  }))
  default = [
    {
      from_port = 101
      to_port   = 101
      protocol  = "tcp"
    },
    {
      from_port = 102
      to_port   = 102
      protocol  = "udp"
    },
    {
      from_port = 103
      to_port   = 103
      protocol  = "tcp"
    }
  ]
}

# Egress rules variable
variable "egress_rules" {
  type = list(object({
    from_port = number
    to_port   = number
    protocol  = string
  }))
  default = [
    {
      from_port = 0
      to_port   = 0
      protocol  = "-1"
    },
    {
      from_port = 102
      to_port   = 102
      protocol  = "udp"
    },
  ]
}
