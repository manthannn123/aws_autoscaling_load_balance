resource "aws_lb_target_group" "scaling-tg" {
  vpc_id      = aws_vpc.auto_scaling.id
  port        = 80
  protocol    = "HTTP"
  name        = "scaling-tg"
  target_type = "instance"

  health_check {
    healthy_threshold   = 2
    unhealthy_threshold = 2
    path                = "/"
    interval            = 30
    protocol            = "HTTP"
    matcher             = "200"
  }
  tags = {
    Name = "scaling-tg"
  }
}

resource "aws_lb" "scaling-lg" {
  load_balancer_type = "application"
  security_groups    = [aws_security_group.auto_scaling_sg.id]
  internal           = false
  name               = "scaling-lg"
  subnets = [
    aws_subnet.public_zone1.id,
    aws_subnet.public_zone2.id,
    aws_subnet.public_zone3.id
  ]
}

resource "aws_lb_listener" "scaling_lb_listener" {
  load_balancer_arn = aws_lb.scaling-lg.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.scaling-tg.arn
  }
}

resource "aws_lb_target_group_attachment" "scaling_tg_attach" {
  target_group_arn = aws_lb_target_group.scaling-tg.arn
  for_each = {
    "server1" = aws_instance.server1,
    "server2" = aws_instance.server2,
    "server3" = aws_instance.server3
  }
  target_id = each.value.id
  port      = 80
}
