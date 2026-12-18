# resource "aws_instance" "web"{

# #   ami           = "ami-0055977a6e828a4f4"
# #   instance_type = "t3.micro"
# }


import {
  id = "i-0472f2aae8e8d543e"
  to = aws_instance.web
}
