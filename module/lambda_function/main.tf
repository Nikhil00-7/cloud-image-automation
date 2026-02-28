resource "aws_iam_role" "lambda_role" {
   name = "${var.lambda_function_name}-execution-role"
   assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
   })
}

resource "aws_iam_policy" "lambda_role_policy" {
  name = "${var.lambda_function_name}-policy"
  policy = jsonencode({
    Version="2012-10-17"
    Statement =[
        {
            Effect = "Allow"
            Action=[
                "logs:CreateLogGroup",
                 "logs:PutLogEvents",
                 "logs:CreateLogStream"
            ]
            Resource ="${aws_iam_role.lambda_role.arn}/*"
        },
        {
            Effect = "Allow"
            Action =[
                "s3:GetObject",
                "s3:GetObjectVersion"
            ]
            Resource="${var.source_bucket_arn}/*"
        },
        {
          Effect ="Allow"
          Action=[
            "s3:PutObject",
            "s3:PutObjectAcl"
          ]
          Resource="${var.destination_bucket_arn}/*"
        },
        {
            Effect ="Allow"
            Action =[
               "cloudwatch:PutMetricData"
            ]
            Resource ="*"
        }

    ]
  })
}


resource "aws_iam_role_policy_attachment" "lambda_role_policy_attachment" {
   role = aws_iam_role.lambda_role.name 
   policy_arn = aws_iam_policy.lambda_role_policy.arn 
}

resource "aws_cloudwatch_log_group" "lambda_group" {
  name =  "/aws/lambda/${var.lambda_function_name}"
  retention_in_days = 7

  tags = {
    Name = "${var.lambda_function_name}-cloudwatch"
  }
}

resource "aws_lambda_function" "lambda_function" {
    function_name = "${var.lambda_function_name}"
    role = aws_iam_role.lambda_role.arn 
    handler = var.handler
    runtime = var.runtime
    filename = var.filename 
    timeout =  var.timeout 
    memory_size = var.memory_size
    layers = var.layers

    environment {
      variables = merge(
        {
        PROCESS_BUCKET = var.destination_bucket.name,
        LOG_LEVEL ="INFO"
        },
        var.environment
      )

    }

    depends_on = [ aws_cloudwatch_log_group.lambda_group ,
     aws_iam_role_policy_attachment.lambda_role_policy_attachment
     ]

}

