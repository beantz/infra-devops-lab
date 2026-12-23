output "rancher_public_ip" {
  value = aws_eip.rancher_eip.public_ip
}

output "k8s_public_ips" {
  value = aws_instance.k8s_nodes[*].public_ip
}

output "k8s_private_ips" {
  value = aws_instance.k8s_nodes[*].private_ip
}

output "dns_records_to_create" {
  value = {
    rancher = "rancher.${var.domain} -> ${aws_eip.rancher_eip.public_ip}"
    apps    = "*.rancher.${var.domain} -> ${join(", ", aws_instance.k8s_nodes[*].public_ip)}"
  }
}
