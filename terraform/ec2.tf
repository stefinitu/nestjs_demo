data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "nestjs_ec2" {
  ami           = data.aws_ami.amazon_linux_2023.id  # Changed this line!
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id] 
  key_name      = aws_key_pair.ec2_key.key_name 
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
  user_data = base64encode(templatefile("${path.module}/user_data.sh.tpl", {
    kms_key_id = data.aws_kms_key.nestjs_key.key_id
    docker_image = var.docker_image
    s3_bucket    = aws_s3_bucket.secrets_bucket.id
  }))
  tags = { Name = "nestjs-ec2" }
}

