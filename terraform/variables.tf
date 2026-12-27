variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "instance_type" {
  description = "EC2 Instance type for free tier"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Sirf Free-Tier eligible instance types (t2.micro ya t3.micro) allow hain."
  }
}

variable "instance_count" {
  description = "Number of web servers to launch"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 2
    error_message = "Kam az kam 2 instances hone chahiye high availability ke liye."
  }
}

variable "my_ip" {
  description = "Public IP address for SSH access"
  type        = string
  default     = "0.0.0.0/0"
}
