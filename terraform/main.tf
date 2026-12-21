
resource "aws_instance" "server" {
  ami                    = "ami-12345678"
  instance_type          = "t3.micro"
  ebs_optimized          = true
  monitoring             = true

  vpc_security_group_ids = [
    aws_security_group.restricted_ssh.id
  ]

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  # CKV_AWS_79: Require IMDSv2
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # CKV_AWS_8: Encrypt the root EBS volume
  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "checkov-dummy-server"
  }
}
