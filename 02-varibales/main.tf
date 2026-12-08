
resource "aws_instance" "expense" {
  ami                    = var.ami
  instance_type          = var.instance_type
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
}

resource "aws_security_group" "expense_sg" {
  name = var.security_group_name

  ingress {
    cidr_blocks = var.ingress_cidr_blocks
    from_port   = var.ingress_from_port
    to_port     = var.ingress_to_port
    protocol    = var.ingress_protocol
  }

  egress {
    cidr_blocks = var.egress_cidr_blocks
    from_port   = var.egress_from_port
    to_port     = var.egress_to_port
    protocol    = var.egress_protocol
  }

  tags = {
    name        = var.tags["Name"]
    environment = var.tags["Environment"]
    terraform   = var.tags["Terraform"]
    project     = var.tags["project"]
  }
}