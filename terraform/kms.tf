data "aws_kms_key" "nestjs_key" {
  key_id = "alias/nestjs-app-key"
}