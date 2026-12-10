output "publicip" {
  value = {
    for name, instance in aws_instance.expense :
  name => instance.public_ip 
  }
  description = "instance publicIp"
}

output "privateIp" {
  value = {
    for name, instance in aws_instance.expense :
    name => instance.private_ip
  }
  description = "instance privateIp"
}