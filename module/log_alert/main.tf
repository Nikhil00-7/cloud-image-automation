resource "aws_cloudwatch_log_metric_filter" "timeout_error" {
  name           = "${var.function_name}-timeout-error"
  log_group_name = var.log_name
  pattern        = "Task timed out"

  metric_transformation {
    name          = var.timeout_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "timeout_error_alarm" {
  alarm_name          = "${var.function_name}-timeout-error-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.timeout_error.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.timeout_error.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-timeout-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}


resource "aws_cloudwatch_log_metric_filter" "memory_error" {
  name           = "${var.function_name}-memory-error"
  log_group_name = var.log_name
  pattern        = "?\"MemoryError\" ?\"Runtime exited with error: signal: killed\""

  metric_transformation {
    name          = var.memory_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "memory_alarm" {
  alarm_name          = "${var.function_name}-memory-error-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.memory_error.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.memory_error.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-memory-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}


resource "aws_cloudwatch_log_metric_filter" "pil_error" {
  name           = "${var.function_name}-pil-error"
  log_group_name = var.log_name
  pattern        = "?\"PIL\" ?\"Image processing failed\" ?\"cannot identify image\""

  metric_transformation {
    name          = var.pil_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "pil_error_alarm" {
  alarm_name          = "${var.function_name}-pil-error-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.pil_error.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.pil_error.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-pil-error-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}



resource "aws_cloudwatch_log_metric_filter" "s3_permission_error" {
  name           = "${var.function_name}-s3-permission-error"
  log_group_name = var.log_name
  pattern        = "?\"AccessDenied\" ?\"Access Denied\" ?\"403\""

  metric_transformation {
    name          = var.s3_permission_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "s3_permission_alarm" {
  alarm_name          = "${var.function_name}-s3-permission-error-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.s3_permission_error.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.s3_permission_error.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-s3-permission-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}


resource "aws_cloudwatch_log_metric_filter" "critical_error" {
  name           = "${var.function_name}-critical-error"
  log_group_name = var.log_name
  pattern        = "[timestamp, request_id, level = CRITICAL*, ...]"

  metric_transformation {
    name          = var.critical_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "critical_error_alarm" {
  alarm_name          = "${var.function_name}-critical-error-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.critical_error.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.critical_error.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-critical-error-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}

resource "aws_cloudwatch_log_metric_filter" "large_image_detected" {
  name           = "${var.function_name}-large-image-detected"
  log_group_name = var.log_name
  pattern        = "\"Large image detected\""

  metric_transformation {
    name          = var.large_image_error_metric
    namespace     = var.namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "large_image_detected_alarm" {
  alarm_name          = "${var.function_name}-large-image-detected-alarm"
  comparison_operator = "GreaterThanThreshold"
  period              = 60
  threshold           = 1
  evaluation_periods  = 1
  statistic           = "Sum"

  metric_name = aws_cloudwatch_log_metric_filter.large_image_detected.metric_transformation[0].name
  namespace   = aws_cloudwatch_log_metric_filter.large_image_detected.metric_transformation[0].namespace

  actions_enabled   = true
  alarm_actions     = [var.log_alerts_topic_arn]
  treat_missing_data = "notBreaching"

  tags = {
    Name     = "${var.function_name}-large-image-detected-alarm"
    Type     = "LogBased"
    Severity = "Critical"
  }
}


resource "aws_cloudwatch_dashboard" "my_dashboard" {
  dashboard_name = "${var.function_name}-dashboard"
  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        x = 0
        y = 0
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.timeout_error.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.timeout_error.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "Timeout Errors"
        }
      },
      {
        type = "metric"
        x = 12
        y = 0
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.memory_error.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.memory_error.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "Memory Errors"
        }
      },
      {
        type = "metric"
        x = 0
        y = 6
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.pil_error.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.pil_error.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "PIL Errors"
        }
      },
      {
        type = "metric"
        x = 12
        y = 6
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.s3_permission_error.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.s3_permission_error.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "S3 Permission Errors"
        }
      },
      {
        type = "metric"
        x = 0
        y = 12
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.critical_error.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.critical_error.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "Critical Errors"
        }
      },
      {
        type = "metric"
        x = 12
        y = 12
        width = 12
        height = 6
        properties = {
          metrics = [
            [ aws_cloudwatch_log_metric_filter.large_image_detected.metric_transformation[0].namespace, aws_cloudwatch_log_metric_filter.large_image_detected.metric_transformation[0].name ]
          ]
          period = 60
          stat = "Sum"
          region = var.region
          title = "Large Image Detected"
        }
      }
    ]
  })
}