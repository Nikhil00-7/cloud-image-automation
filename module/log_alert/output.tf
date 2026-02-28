output "timeout_metric_name" {
  value = aws_cloudwatch_log_metric_filter.timeout_error.metric_transformation[0].name
}

output "timeout_alarm_name" {
  value = aws_cloudwatch_metric_alarm.timeout_error_alarm.alarm_name
}

output "timeout_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.timeout_error_alarm.arn
}


output "memory_metric_name" {
  value = aws_cloudwatch_log_metric_filter.memory_error.metric_transformation[0].name
}

output "memory_alarm_name" {
  value = aws_cloudwatch_metric_alarm.memory_alarm.alarm_name
}

output "memory_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.memory_alarm.arn
}

output "pil_metric_name" {
  value = aws_cloudwatch_log_metric_filter.pil_error.metric_transformation[0].name
}

output "pil_alarm_name" {
  value = aws_cloudwatch_metric_alarm.pil_error_alarm.alarm_name
}

output "pil_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.pil_error_alarm.arn
}

output "s3_permission_metric_name" {
  value = aws_cloudwatch_log_metric_filter.s3_permission_error.metric_transformation[0].name
}

output "s3_permission_alarm_name" {
  value = aws_cloudwatch_metric_alarm.s3_permission_alarm.alarm_name
}

output "s3_permission_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.s3_permission_alarm.arn
}

output "critical_metric_name" {
  value = aws_cloudwatch_log_metric_filter.critical_error.metric_transformation[0].name
}

output "critical_alarm_name" {
  value = aws_cloudwatch_metric_alarm.critical_error_alarm.alarm_name
}

output "critical_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.critical_error_alarm.arn
}

output "large_image_metric_name" {
  value = aws_cloudwatch_log_metric_filter.large_image_detected.metric_transformation[0].name
}

output "large_image_alarm_name" {
  value = aws_cloudwatch_metric_alarm.large_image_detected_alarm.alarm_name
}

output "large_image_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.large_image_detected_alarm.arn
}

output "dashboard_name" {
   value = aws_cloudwatch_dashboard.my_dashboard.dashboard_name
}

output "dashboard_arn" {
  value = aws_cloudwatch_dashboard.my_dashboard.dashboard_arn
}