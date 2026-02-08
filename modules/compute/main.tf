resource "aws_instance" "web_server" {
  count                       = length(var.public_subnet_ids)
  ami                         = var.instance_image
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.web_ssh.id]
  subnet_id                   = element(var.public_subnet_ids, count.index)
  user_data                   = <<-EOF
              #!/bin/bash
              # Wait for background updates
              while fuser /var/lib/dpkg/lock-frontend >/dev/null 2>&1; do sleep 5; done
              
              apt-get update -y
              apt-get install -y apache2
              
              echo "<h1>Hello from $(hostname)</h1>" > /var/www/html/index.html
              
              # Start and enable service
              systemctl enable apache2
              systemctl start apache2
              EOF
  user_data_replace_on_change = true
  tags = {
    Name = "web-server-${count.index + 1}"
  }
}
