resource "aws_security_group" "common" {
  name = "${var.project}-${var.env}-common"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }
}

resource "aws_instance" "main" {
  ami           = data.aws_ami.joindevops.id
  instance_type = var.instance_type

  vpc_security_group_ids = [
    aws_security_group.common.id
  ]

  tags = merge(
    local.common-tags,
    {
      Name = "${var.project}-${var.env}-${var.component}"
    }
  )
}