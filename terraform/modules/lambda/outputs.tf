output "lambda_function_name" {
  description = "Nombre de la funcion Lambda"
  value       = aws_lambda_function.deployment.function_name
}

output "lambda_function_arn" {
  description = "ARN de la funcion Lambda"
  value       = aws_lambda_function.deployment.arn
}

output "sns_topic_arn" {
  description = "ARN del topico SNS de notificaciones"
  value       = aws_sns_topic.deployment.arn
}