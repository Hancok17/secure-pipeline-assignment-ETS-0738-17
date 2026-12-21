
resource "aws_security_group" "restricted_ssh" {
  name        = "restricted-ssh-sg"
  description = "Security group allowing restricted SSH access"

  ingress {
    description = "Allow SSH from trusted IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.10/32"]
  }
}

resource "aws_instance" "server" {
  ami           = "ami-12345678"
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.restricted_ssh.id
  ]

  tags = {
    Name = "server"
  }
}
