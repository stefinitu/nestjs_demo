resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 4096

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_key_pair" "ec2_key" {
  key_name   = "nestjs-key"
  public_key = tls_private_key.ec2_key.public_key_openssh
}


resource "local_file" "ec2_private_key_file" {
  filename        = "${path.module}/nestjs-ec2.pem"
  content         = tls_private_key.ec2_key.private_key_pem
  file_permission = "0400" 
}
