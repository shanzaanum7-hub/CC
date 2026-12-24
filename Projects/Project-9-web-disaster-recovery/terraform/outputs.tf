output "backup_bucket_name" {
  value = module.backup_bucket.bucket_name
}
output "gateway_public_ip" {
  value = module.gateway.public_ip
}
output "backend_a_public_ip" {
  value = module.backends.backend_a_public_ip
}
output "backend_b_public_ip" {
  value = module.backends.backend_b_public_ip
}
output "backend_a_private_ip" {
  value = module.backends.backend_a_private_ip
}
output "backend_b_private_ip" {
  value = module.backends.backend_b_private_ip
}
