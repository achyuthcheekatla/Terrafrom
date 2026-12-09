variable "environment" {
  default = "dev"
}

variable "project" {
  default = "expense"
}

/* variable project{
    default="expense"
} */

variable "instance" {
  type        = list(any)
  default     = ["database", "backend", "frontend"]
  description = "The instance EC2"

  #   validation {
  #     condition     = contains(["database", "backend", "frontend"], var.instance)
  #     error_message = "Environment must be one of: dev, sit, prod"
  #   }
}