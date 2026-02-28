resource "aws_s3_bucket" "source_bucket" {
  bucket= "${var.source_bucket}-source"

  tags = {
    Name ="source bucket"
    Environment= "dev"
  }
}

resource "aws_s3_bucket_public_access_block" "private_source_bucket" {
  bucket =  aws_s3_bucket.source_bucket.id 

  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true 
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "source_bucket_versioning" {
  bucket = aws_s3_bucket.source_bucket.id 

versioning_configuration {
  status = "Enabled"
}
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt_source_bucket_data" {
  bucket = aws_s3_bucket.source_bucket.id 

  rule{
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


resource "aws_s3_bucket" "destination_bucket" {
   bucket = "${var.source_bucket}-destination"
   
   tags = {
     Name = "destination_bucket"
    Environment ="dev"
   }
}

resource "aws_s3_bucket_public_access_block" "private_destination_bucket" {
  bucket =  aws_s3_bucket.destination_bucket.id 

  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true 
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "destination_bucket_versioning" {
  bucket = aws_s3_bucket.destination_bucket.id 

versioning_configuration {
  status = "Enabled"
}
}


resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt_destination_bucket_data" {
  bucket = aws_s3_bucket.destination_bucket.id

  rule{
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

