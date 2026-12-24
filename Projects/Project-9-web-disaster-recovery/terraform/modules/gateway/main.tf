resource "aws_security_group" "gateway_sg" {
  name        = "${var.project_name}-gateway-sg"
  description = "Allow HTTP from internet and SSH from Admin"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP Public"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH Admin"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-gateway-sg"
    Project = var.project_name
  }
}

resource "aws_instance" "gateway" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.gateway_sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "${var.project_name}-gateway"
    Role    = "gateway"
    Project = var.project_name
  }
}
