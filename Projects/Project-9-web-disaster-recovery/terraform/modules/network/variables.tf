variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "public_subnet_a_cidr" {
  type    = string
  default = "10.0.1.0/24"
}
variable "public_subnet_b_cidr" {
  type    = string
  default = "10.0.2.0/24"
}
variable "availability_zone_a" {
  type    = string
  default = "us-east-1a"
}
variable "availability_zone_b" {
  type    = string
  default = "us-east-1b"
}
variable "project_name" {
  type    = string
  default = "project9-dr"
}
