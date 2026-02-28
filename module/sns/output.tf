output "critical_topic_name" {
  value = aws_sns_topic.critical_erros.name
}

output "critical_topic_arn" {
  value = aws_sns_topic.critical_erros.arn 
}

output "performance_topic_name" {
  value = aws_sns_topic.performance_alert.name
}

output "performance_topic_arn" {
  value = aws_sns_topic.performance_alert.arn
}

output "log_alert_name" {
  value = aws_sns_topic.log_alert.name
}

output "log_alert_arn" {
  value = aws_sns_topic.log_alert.arn
}

output "critical_topic_policy" {
   value = aws_sns_topic_policy.critical_erros_policy.policy
}

output "performace_topic_policy" {
  value = aws_sns_topic_policy.performace_alert_policy.policy
}

output "log_policy" {
  value = aws_sns_topic_policy.log_alert_policy.policy
}