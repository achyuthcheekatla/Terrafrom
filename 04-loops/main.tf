
resource "aws_instance" "expense" {
  count         = 3
  ami           = "ami-0055977a6e828a4f4"
  instance_type = "t3.micro"
  vpc_security_group_ids = [
    aws_security_group.common[count.index].id,
    aws_security_group.expense_sg[count.index].id
  ]
  tags = {
    Name = "${var.project}-${var.environment}-${var.instance[count.index]}"
  }
}
resource "aws_security_group" "common" {
  count = 3
  name  = "${var.project}-${var.environment}-common-${count.index}"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  tags = {
    name = "${var.project}-${var.environment}-${var.instance[count.index]}-common"
  }
}
resource "aws_security_group" "expense_sg" {
  count = 3
  name  = "${var.project}-${var.environment}-${var.instance[count.index]}"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
  }

  tags = {
    name = "${var.project}-${var.environment}-${var.instance[count.index]}"
  }
}

