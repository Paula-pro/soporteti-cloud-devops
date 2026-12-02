terraform {
  required_version = ">= 1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_caller_identity" "current" {}

data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux_2023.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 8
  }

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              cat <<'HTML' > /var/www/html/index.html
              <!DOCTYPE html>
              <html lang="es">
              <head>
                <meta charset="UTF-8">
                <title>SoporteTI Cloud - Estado de Servicios</title>
                <style>
                  body { font-family: Arial, sans-serif; background: #f4f6f9; color: #222; text-align: center; padding: 50px; }
                  .card { background: #fff; max-width: 600px; margin: auto; padding: 30px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
                  .ok { color: #198754; font-weight: bold; }
                </style>
              </head>
              <body>
                <div class="card">
                  <h1>SoporteTI Cloud - Mesa de Ayuda</h1>
                  <p>Estado del Portal: <span class="ok">OPERATIVO</span></p>
                  <p>Infraestructura desplegada con Terraform (IaC) y GitHub Actions en AWS.</p>
                  <p><small>Evaluacion 4 DevOps - INACAP | Paula Cofre</small></p>
                </div>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name    = "${var.project_name}-web"
    Project = var.project_name
  }
}
