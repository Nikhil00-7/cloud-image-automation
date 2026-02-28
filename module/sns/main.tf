

resource "aws_sns_topic" "critical_erros" {
  name = "${var.project_name}-${var.environment}-critical-alert"
  tags = {
    Name = "${var.project_name}-critical-alert"
    AlertType = "critical_alert"
  }
}

resource "aws_sns_topic" "performance_alert" {
  name = "${var.project_name}-${var.environment}-performance-alert"
  tags = {
    Name = "${var.project_name}-performance-alert"
    AlertType = "performance_alert"
  }
}

resource "aws_sns_topic" "log_alert" {
  name = "${var.project_name}-${var.environment}-log-alert"
  tags = {
    Name = "${var.project_name}-log-alert"
    AlertType = "log_alert"
  }
}

resource "aws_sns_topic_subscription" "log_email" {
  count  = var.endpoint != "" ? 1: 0
  topic_arn = aws_sns_topic.log_alert.arn 
  protocol = "email"
  endpoint = var.endpoint
}


resource "aws_sns_topic_policy" "critical_erros_policy" {
   arn = aws_sns_topic.critical_erros.arn
   policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Effect = "Allow"
            Principal = {
            Service = "cloudwatch.amazonaws.com"
        }
        Action = [
                "SNS:Publish"
            ]
            Resource = aws_sns_topic.critical_erros.arn
        }
    ]
   })
}

resource "aws_sns_topic_policy" "performace_alert_policy" {
   arn = aws_sns_topic.performance_alert.arn
   policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Effect = "Allow"
            Principal = {
            Service = "cloudwatch.amazonaws.com"
        }
        Action = [
                "SNS:Publish"
            ]
            Resource = aws_sns_topic.performance_alert.arn
        }
    ]
   })
}

resource "aws_sns_topic_policy" "log_alert_policy" {
   arn = aws_sns_topic.log_alert.arn
   policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Effect = "Allow"
            Principal = {
            Service = "cloudwatch.amazonaws.com"
        }
        Action = [
                "SNS:Publish"
            ]
            Resource = aws_sns_topic.log_alert.arn
        }
    ]
   })
}
