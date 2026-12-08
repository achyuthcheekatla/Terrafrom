
resource "aws_instance" "expense" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = var.environment == dev ? "t3.micro" : "t3.small
  vpc_security_group_ids = [aws_security_group.expense_sg.id]
  tags = {
    Name = "expenseWorld"
  }
}

resource "aws_security_group" "expense_sg" {
  name = "expense_security_group"

  ingress {
    cidr_blocks = ["10.0.0.0/8"]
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
    name = "sg_expense"
  }
}