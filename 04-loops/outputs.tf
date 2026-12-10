output "pub_ip" {
    value =  aws_instance.expense[*].public_ip
    description = "instance public Ip"
}

output "prvt_ip" {
    value =  aws_instance.expense[*].private_ip
    description = "instance public Ip"
}