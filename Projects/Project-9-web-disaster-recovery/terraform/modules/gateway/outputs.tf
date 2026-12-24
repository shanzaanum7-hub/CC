output "public_ip" {
  value = aws_instance.gateway.public_ip
}
output "gateway_sg_id" {
  value = aws_security_group.gateway_sg.id
}
