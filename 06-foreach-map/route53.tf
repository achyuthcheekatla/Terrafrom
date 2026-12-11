resource "aws_route53_record" "dns" {
  #for_each = var.instances
  for_each = aws_instance.expense
  zone_id  = var.zoneid
  name     = "${each.key}.${var.domain_name}" #achsam.online"
  type     = "A"
  ttl      = 1

  #records = [each.value.private_ip]
  records = [
    each.key == "frontend" ? each.value.public_ip : each.value.private_ip
  ]

}

