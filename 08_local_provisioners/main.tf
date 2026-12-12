resource "aws_instance" "expense" {
  ami           = var.ami_id
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.common.id]

  provisioner "local-exec" {
    command = "echo Hello Word"
  }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx"
    ]
  }
  tags = {
    Name = "expense-provisioners"
  }

}

resource "aws_security_group" "common" {
  #for_each = var.instances
  name = "${var.project}-${var.environment}-common"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = -1
  }
  
  # ingress {
  #   cidr_blocks = ["0.0.0.0/0"]
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   description = "Allow ssh"
  # }

  # ingress {
  #   cidr_blocks = ["0.0.0.0/0"]
  #   from_port   = 80
  #   to_port     = 80
  #   protocol    = "http"
  #   description = "Allow http"
  # }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = -1
  }

  tags = {
    Name = "${var.project}-${var.environment}-common"
  }
}