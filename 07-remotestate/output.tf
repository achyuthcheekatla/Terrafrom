output "records" {
  value = {
    for key, record in aws_route53_record.dns :
    key => {
       dns_name = record.name

      ip_type = key == "frontend" ? "public_ip" : "private_ip"

      ip_address = record.records
    }
  }
  description = "r53"
}
