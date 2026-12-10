resource "aws_instance" "expense" {
  instance_type = var.instance_type
  for_each      = toset(var.instances)
  ami           = var.ami_id
  vpc_security_group_ids = [aws_security_group.expense_sg[each.key].id,
  aws_security_group.common[each.key].id]

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
}

resource "aws_security_group" "common" {
  for_each = toset(var.instances)
  name = "${var.project}-${var.environment}-${each.key}-common"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    description = "Allow ssh"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}-common"
  }
}
resource "aws_security_group" "expense_sg" {
  for_each = toset(var.instances)
  name = "${var.project}-${var.environment}-${each.key}"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    description = "Allow ssh"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
}