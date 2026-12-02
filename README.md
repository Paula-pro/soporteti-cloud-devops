# SoporteTI Cloud — Implementación DevOps e IaC en AWS

Proyecto desarrollado para la **Evaluación Sumativa 4 (Semana 17)** de la asignatura **DevOps** en **INACAP** (Ingeniería en Informática) por **Paula Cofré**.

## 1. Descripción del Caso
**SoporteTI Cloud** es un portal web interno de estado de servicios y mesa de ayuda diseñado para informar en tiempo real la disponibilidad operativa a los usuarios de la organización. El despliegue se implementa completamente mediante Infraestructura como Código (IaC) en AWS, integrando automatización CI/CD, seguridad bajo el principio de mínimo privilegio, monitoreo y trazabilidad.

## 2. Requerimientos Principales
- **Despliegue reproducible:** Infraestructura declarada en Terraform (`v1.9.5`) sin configuración manual por consola.
- **Seguridad DevOps:** Rol IAM de mínimo privilegio, credenciales protegidas en GitHub Secrets, puerto SSH (22) cerrado, IMDSv2 obligatorio y almacenamiento cifrado.
- **Monitoreo y trazabilidad:** Logs centralizados y alarma de CPU en Amazon CloudWatch, notificaciones en Amazon SNS y auditoría de eventos con AWS CloudTrail sobre un bucket S3 cifrado y privado.

## 3. Diagrama de Arquitectura

```mermaid
flowchart TB
    subgraph DevOps["CI/CD y Código (GitHub)"]
        GH["Repositorio GitHub<br/>Terraform v1.9.5 + test_security.sh"] --> GHA["GitHub Actions<br/>(fmt, validate, security, plan)"]
        SEC["GitHub Secrets<br/>(Credenciales AWS)"] -.-> GHA
    end

    subgraph AWS["AWS Cloud (us-east-1)"]
        SG["Security Group<br/>Solo HTTP (80) / Sin SSH (22)"] --> EC2["EC2 Amazon Linux 2023<br/>Apache HTTP + EBS Cifrado + IMDSv2"]
        IAM["Rol IAM (Mínimo Privilegio)<br/>soporteti-cloud-ec2-role"] -.-> EC2
        EC2 --> CW["CloudWatch<br/>Logs (14 días) + Alarma CPU > 70%"]
        CW --> SNS["Amazon SNS<br/>Tópico de Alertas"]
        CT["AWS CloudTrail<br/>Auditoría y Trazabilidad"] --> S3["Bucket S3 Cifrado<br/>Acceso Público Bloqueado"]
    end

    GHA -->|Validación y Plan IaC| AWS
