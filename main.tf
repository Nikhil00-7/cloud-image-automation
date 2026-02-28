module "s3" {
  source = "./module/s3"
}

module "sns" {
  source = "./module/sns"
  environment = var.environment
project_name =var.project_name

endpoint=  var.endpoint
}

resource "aws_lambda_layer_version" "pillow_layering" {
  count               = fileexists("${path.module}/pillow_layer.zip") ? 1 : 0
  filename            = "${path.module}/pillow_layer.zip"
  layer_name          = var.function_name
  compatible_runtimes = ["python3.10"]
  description         = "Pillow library for image processing"
}

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda//lambda_function.py"
  output_path = "${path.module}/lambda/lambda_function.zip"
}

module "log_alert" {
   source = "./module/log_alert"
   namespace ="${var.project_name}-${var.environment}"
    function_name = var.lambda_function_name
    log_name = "/aws/lambda/${var.lambda_function_name}"
    log_alerts_topic_arn = module.sns.log_alert_arn
    timeout_error_metric = "${var.lambda_function_name}-timeout-error"
    memory_error_metric = "${var.lambda_function_name}-memory-error"
    pil_error_metric = "${var.lambda_function_name}-pil-error"
    s3_permission_error_metric = "${var.lambda_function_name}-s3-permission-error"

    critical_error_metric = "${var.lambda_function_name}-critical-error"
    region = var.region
    large_image_error_metric = "${var.lambda_function_name}-large-image-error"
   critical_error = "CRITICAL"
}

module "lambda_function" {
  source = "./module/lambda_function"
  lambda_function_name = var.lambda_function_name
  filename = data.archive_file.lambda_zip.output_path
  handler = "lambda_function.lambda_handler"
  runtime = "python3.10"
  environment = {}
  layers = aws_lambda_layer_version.pillow_layering[*].arn
  source_bucket_arn = module.s3.source_bucket_arn
  destination_bucket_arn = module.s3.destination_bucket_arn
  destination_bucket = {
    name = module.s3.destination_bucket_name
    id = module.s3.destination_bucket_id
  }
}

resource "aws_s3_bucket_notification" "notification" {
   bucket= module.s3.source_bucket_id
    lambda_function {
     lambda_function_arn = module.lambda_function.lambda_function_arn
     events              = ["s3:ObjectCreated:*"]
    }
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowExecutionFromS3Bucket"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_function.lambda_function_name
  principal     = "s3.amazonaws.com"
  source_arn    = module.s3.source_bucket_arn
}