variable "aws_region" {
  type    = string
  default = "us-east-1"
}
variable "project_name" {
  type    = string
  default = "project9-dr"
}
variable "instance_type" {
  type    = string
  default = "t2.micro"
}
variable "ami_id" {
  type        = string
  description = "Ubuntu 22.04 LTS AMI ID"
  default     = "ami-0c7217cdde317cfec"
}
variable "key_name" {
  type        = string
  description = "Existing AWS SSH Key Pair Name"
  default     = "vockey"
}
variable "admin_ip" {
  type        = string
  description = "Admin IP CIDR"
  default     = "0.0.0.0/0"
}
