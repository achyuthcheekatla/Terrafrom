
variable "region" {
  type        = string
  default     = "us-east-1"
  description = "The AWS region to deploy resources in"
}

variable "ami" {
  type = string
  #default = "ami-0055977a6e828a4f4"
  description = "The AMI ID for the EC2 instance"
}

variable "instance_type" {
  type = string
  #default = "t3.micro"
  description = "The instance type for the EC2 instance"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "Environment must be one of: t3.micro, t3.small, t3.medium."
  }
}

variable "vpc_security_group_ids" {
  type        = list(string)
  default     = []
  description = "List of VPC security group IDs to associate with the instance"
}

variable "security_group_name" {
  type        = string
  default     = "expense_sg"
  description = "The name of the security group"
}

variable "ingress_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "List of CIDR blocks to allow in the security group"
}

variable "ingress_to_port" {
  type        = number
  default     = 80
  description = "ingress to port security group"
}

variable "ingress_from_port" {
  type        = number
  default     = 80
  description = "ingress to port security group"
}

variable "ingress_protocol" {
  type        = string
  default     = "tcp"
  description = "ingree protocol in security group"
}


variable "egress_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "List of CIDR blocks to allow in the security group"
}

variable "egress_to_port" {
  type        = number
  default     = 80
  description = "ingress to port security group"
}

variable "egress_from_port" {
  type        = number
  default     = 80
  description = "ingress to port security group"
}

variable "egress_protocol" {
  type        = string
  default     = "tcp"
  description = "ingree protocol in security group"
}
variable "tags" {
  type = map(string)
  default = {
    Name        = "expense-database"
    Environment = "dev"
    Terraform   = "true"
    project     = "expense"
  }
  description = "Tags to apply to the EC2 instance"
}