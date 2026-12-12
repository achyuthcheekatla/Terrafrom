variable "instance_type" {
  default = "t3.micro"
}

variable "instance" {
  default = "nginx"
}
# variable "instances" {
#   type = map(any)
#   default = {
#     frontend = {
#       instance_type = "t3.micro"
#       port_no       = 80
#       description   = "frontend"
#     },
#     backend = {
#       instance_type = "t3.small"
#       port_no       = 8080
#       description   = "backend"
#     },
#     database = {
#       instance_type = "t3.micro"
#       port_no       = 3306
#       description   = "database"
#     }
#   }
# }

variable "ami_id" {
  type    = string
  default = "ami-0055977a6e828a4f4"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project" {
  type    = string
  default = "expense"
}

variable "domain_name" {
  type    = string
  default = "achsam.online"
}

variable "zoneid" {
  type    = string
  default = "Z00199813AJ4BNOAL6QNC"
}

variable "password" {
  sensitive = true
  default   = "DevOps321"
}