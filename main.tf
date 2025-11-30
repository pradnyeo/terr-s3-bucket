provider "aws" {
  region = "ap-south-1"
}
resource "aws_s3_bucket" "pradnyeo-1" {
  bucket = "pradnyeo-1"
}
resource "aws_s3_bucket_acl" "pradnyeo-1_acl" {
  bucket = "aws_s3_bucket.pradnyeo-1.id"
  acl    = "private"
}
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = "aws_s3_bucket.pradnyeo-1.id"
  versioning_configration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "default" {
  bucket = aws_S3_bucket.pradnyeo-1.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


resource "aws_s3_bucket" "pradnyeo-2" {
  bucket = "pradnyeo-2"
}
resource "aws_s3_bucket_acl" "pradnyeo-2_acl" {
  bucket = "aws_s3_bucket.pradnyeo-2.id"
  acl    = "private"
}
resource "aws_s3_bucket_versioning" "versioning-2" {
  bucket = "aws_s3_bucket.pradnyeo-2.id"
  versioning_configration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "default-2" {
  bucket = aws_S3_bucket.pradnyeo-2.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


