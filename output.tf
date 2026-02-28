
output "source_bucket_name" {
  value       = module.s3.source_bucket_name
  description = "The name of the source S3 bucket"
}

output "source_bucket_arn" {
  value       = module.s3.source_bucket_arn
  description = "The ARN of the source S3 bucket"
}

output "destination_bucket_name" {
  value       = module.s3.destination_bucket_name
  description = "The name of the destination S3 bucket"
}

output "destination_bucket_arn" {
  value       = module.s3.destination_bucket_arn
  description = "The ARN of the destination S3 bucket"
}


output "lambda_function_name" {
  value       = module.lambda_function.lambda_function_name
  description = "The name of the Lambda function"
}

output "lambda_function_arn" {
  value       = module.lambda_function.lambda_function_arn
  description = "The ARN of the Lambda function"
}


output "pillow_layer_arn" {
  value       = aws_lambda_layer_version.pillow_layering[*].arn
  description = "ARN of the Pillow Lambda layer"
}


output "sns_topic_arn" {
  value       = module.sns.log_alert_arn
  description = "The ARN of the SNS topic for notifications"
}


output "s3_notification_lambda" {
  value       = aws_s3_bucket_notification.notification.lambda_function[*].lambda_function_arn
  description = "Lambda function ARN triggered by S3 notifications"
}


output "lambda_permission_statement_id" {
  value       = aws_lambda_permission.allow_s3.statement_id
  description = "Statement ID for S3 -> Lambda permission"
}