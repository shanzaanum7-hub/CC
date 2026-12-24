resource "aws_iam_role" "backend_s3_role" {
  name = "${var.project_name}-backend-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "backend_s3_policy" {
  name = "${var.project_name}-s3-rw-policy"
  role = aws_iam_role.backend_s3_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          var.backup_bucket_arn,
          "${var.backup_bucket_arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_instance_profile" "backend_profile" {
  name = "${var.project_name}-backend-profile"
  role = aws_iam_role.backend_s3_role.name
}

resource "aws_security_group" "backends_sg" {
  name        = "${var.project_name}-backends-sg"
  description = "Allow HTTP only from Gateway SG and SSH from Admin"
  vpc_id      = var.vpc_id

  ingress {
    description     = "HTTP from Gateway"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [var.gateway_sg_id]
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
    Name    = "${var.project_name}-backends-sg"
    Project = var.project_name
  }
}

resource "aws_instance" "backend_a" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_a_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.backends_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.backend_profile.name
  associate_public_ip_address = true

  tags = {
    Name    = "${var.project_name}-backend-a"
    Role    = "backend"
    Project = var.project_name
  }
}

resource "aws_instance" "backend_b" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_b_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.backends_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.backend_profile.name
  associate_public_ip_address = true

  tags = {
    Name    = "${var.project_name}-backend-b"
    Role    = "backend"
    Project = var.project_name
  }
}
