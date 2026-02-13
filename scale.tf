resource "aws_autoscaling_group" "auto_scale_group" {
  name             = "auto_scale_group"
  desired_capacity = 2
  min_size         = 2
  max_size         = 5

  launch_template {
    id      = aws_launch_template.template_for_scaling.id
    version = "$Latest"
  }
  vpc_zone_identifier = [
    aws_subnet.public_zone1.id,
    aws_subnet.public_zone2.id,
    aws_subnet.public_zone3.id
  ]
  target_group_arns = [aws_lb_target_group.scaling-tg.arn]
}

resource "aws_autoscaling_policy" "cpu_based_policy" {
  autoscaling_group_name = aws_autoscaling_group.auto_scale_group.id
  policy_type            = "TargetTrackingScaling"
  name                   = "cpu_based_policy"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 80.0
  }
}
