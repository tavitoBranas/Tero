# 1. SNS Topic
resource "aws_sns_topic" "deployment" {
  name              = "${var.project_name}-deployment-notifications"
  kms_master_key_id = "alias/aws/sns"
}

# 2. Suscripcion por correo electronico
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.deployment.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

# 3. Empaquetado del codigo Python
data "archive_file" "lambda" {
  type        = "zip"
  source_file = "${path.module}/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

# 4. Funcion Lambda
resource "aws_lambda_function" "deployment" {
  function_name = "${var.project_name}-deploy-notification"
  role          = var.lab_role_arn

  runtime = "python3.12"
  handler = "lambda_function.lambda_handler"

  filename         = data.archive_file.lambda.output_path
  source_code_hash = data.archive_file.lambda.output_base64sha256

  timeout     = 10
  memory_size = 128

  environment {
    variables = {
      SNS_TOPIC_ARN = aws_sns_topic.deployment.arn
    }
  }
}