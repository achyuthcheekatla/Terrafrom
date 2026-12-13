locals {
    common-tags = {
        Project = var.project
        Environment = var.env
        Terraform = true
    }
}