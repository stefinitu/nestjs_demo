provider "aws" {
  region = "ap-northeast-2"  # change to your region
}

resource "aws_kms_key" "nestjs_key" {
  description             = "KMS key for NestJS EC2 secrets"
  deletion_window_in_days = 7
}

resource "aws_kms_alias" "nestjs_alias" {
  name          = "alias/nestjs-app-key"
  target_key_id = aws_kms_key.nestjs_key.id
}
