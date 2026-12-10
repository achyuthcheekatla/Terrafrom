variable "instance_type" {
  default = "t3.micro"
}

variable "instances" {
  default = ["mysql", "java", "angular"]
}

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