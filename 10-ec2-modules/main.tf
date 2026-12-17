module "roboshop" {
  source = "./ec2"

  project     = var.project
  environment = var.environment
}