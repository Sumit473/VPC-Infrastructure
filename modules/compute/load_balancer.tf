resource "aws_lb" "load_balancer" {
  name               = "lb-main"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.web_ssh.id]
  subnets            = var.public_subnet_ids
  tags = {
    Name = "app-lb-main"
  }
}

resource "aws_lb_target_group" "computes" {
  name     = "lb-tg-main"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path = "/"
    port = "traffic-port"
  }

  tags = {
    Name = "servers-target-group"
  }
}

resource "aws_lb_target_group_attachment" "computes_attachment" {
  count            = length(aws_instance.web_server)
  target_group_arn = aws_lb_target_group.computes.arn
  target_id        = aws_instance.web_server[count.index].id
  port             = 80
}

resource "aws_lb_listener" "forward_to_tg" {
  load_balancer_arn = aws_lb.load_balancer.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.computes.arn
    type             = "forward"
  }
}
