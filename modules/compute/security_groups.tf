resource "aws_security_group" "web_ssh" {
  name        = "web-ssh-access"
  description = "Security group for Web and SSH"
  vpc_id      = var.vpc_id

  tags = {
    Name = "web-ssh-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  for_each = { for r in local.ingress_rules : r.port => r }

  security_group_id = aws_security_group.web_ssh.id
  description       = each.value.description
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = each.value.port
  to_port           = each.value.port
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.web_ssh.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
