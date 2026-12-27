output "server_public_ips" {
  description = "Public IP addresses of all EC2 instances"
  value       = aws_instance.web_servers[*].public_ip
}

output "load_balancer_dns_name" {
  description = "Website URL through Load Balancer"
  value       = "http://${aws_lb.techfest_alb.dns_name}"
}
