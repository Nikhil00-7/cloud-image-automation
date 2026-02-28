output "source_bucket_name" {
   value = aws_s3_bucket.source_bucket.bucket
}

output "source_bucket_arn" {
  value = aws_s3_bucket.source_bucket.arn
}

output "destination_bucket_name" {
  value = aws_s3_bucket.destination_bucket.bucket
}

output "destination_bucket_arn" {
  value = aws_s3_bucket.destination_bucket.arn
}

output "source_bucket_id" {
   value = aws_s3_bucket.source_bucket.id
}

output "destination_bucket_id" {
   value = aws_s3_bucket.destination_bucket.id
}