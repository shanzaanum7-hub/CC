output "backend_a_private_ip" { value = aws_instance.backend_a.private_ip }
output "backend_a_public_ip"  { value = aws_instance.backend_a.public_ip }
output "backend_b_private_ip" { value = aws_instance.backend_b.private_ip }
output "backend_b_public_ip"  { value = aws_instance.backend_b.public_ip }
