output "function_name" {
  value = aws_lambda_function.lambda_function.function_name
}

output "function_arn" {
  value = aws_lambda_function.lambda_function.arn 
}

output "lambda_function_name" {
  value = aws_lambda_function.lambda_function.function_name
}

output "lambda_function_arn" {
  value = aws_lambda_function.lambda_function.arn
}

output "function_invokation" {
  value = aws_lambda_function.lambda_function.invoke_arn
}

output "function_role_name" {
  value = aws_iam_role.lambda_role.name
}

output "function_role_arn" {
  value = aws_iam_role.lambda_role.arn
}

output "log_group" {
  value = aws_cloudwatch_log_group.lambda_group.name
}

output "log_group_arn" {
   value = aws_cloudwatch_log_group.lambda_group.arn
}