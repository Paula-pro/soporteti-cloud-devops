variable "aws_region" {
  description = "Region de AWS para el despliegue"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefijo de nombres para los recursos del proyecto"
  type        = string
  default     = "soporteti-cloud"
}

variable "instance_type" {
  description = "Tipo de instancia EC2 (capa gratuita)"
  type        = string
  default     = "t2.micro"
}
