resource "aws_security_group" "restricted_ssh" {
  name        = "restricted-ssh-sg"
  description = "Restrict SSH access to trusted IP"

  ingress {
    description = "Allow SSH from trusted IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.10/32"]
  }
}