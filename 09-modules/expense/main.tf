module "ec2" {
  source         = "../aws-ec2/"

  project        = "expanse"
  env            = "dev"
  component      = "mysql"
  instance_type  = "t3.micro"
  #security_group = var.security_group.common.id
  
}