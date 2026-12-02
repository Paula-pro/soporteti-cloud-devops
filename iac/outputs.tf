output "web_public_ip" {
  description = "IP publica de la instancia EC2"
  value       = aws_instance.web.public_ip
}

output "web_url" {
  description = "URL del portal SoporteTI Cloud"
  value       = "http://${aws_instance.web.public_ip}"
}

output "security_group_id" {
  description = "ID del Security Group"
  value       = aws_security_group.web_sg.id
}

output "iam_role_arn" {
  description = "ARN del rol IAM de minimo privilegio"
  value       = aws_iam_role.ec2_role.arn
}

output "cloudtrail_name" {
  description = "Nombre del registro de auditoria CloudTrail"
  value       = aws_cloudtrail.main_trail.name
}
