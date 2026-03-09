variable "aws_region" {
  description = "AWS region"
  default     = "ap-northeast-2" # Seoul
}

variable "docker_image" {
  description = "Docker image to run for NestJS"
  type        = string
  default     = "stefinitu/nestjs-app:latest"
}
