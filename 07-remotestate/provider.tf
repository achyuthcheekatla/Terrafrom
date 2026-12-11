terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.70.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-expense-remote-92s"
    key          = "remote-expense-terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}


# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}
