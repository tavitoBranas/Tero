variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
}

variable "lab_role_arn" {
  description = "ARN del rol LabRole utilizado por Lambda"
  type        = string
}

variable "notification_email" {
  description = "Correo electrónico para las notificaciones de despliegue"
  type        = string
}