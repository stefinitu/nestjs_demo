resource "aws_s3_bucket" "secrets_bucket" {
  bucket = "nestjs-secrets-bucket-${random_id.bucket_id.hex}"
}

resource "aws_s3_bucket_ownership_controls" "secrets_bucket_ownership" {
  bucket = aws_s3_bucket.secrets_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "secrets_bucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.secrets_bucket_ownership]
  
  bucket = aws_s3_bucket.secrets_bucket.id
  acl    = "private"
}

resource "random_id" "bucket_id" {
  byte_length = 4
}


resource "aws_s3_object" "env_enc" {
  bucket = aws_s3_bucket.secrets_bucket.id
  key    = "secret.enc"
  source = "secret.enc"
  etag   = filemd5("secret.enc")
}