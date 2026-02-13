resource "aws_sns_topic" "cpu_high_alert" {
  name = "cpu_high_alert"
  tags = {
    Name = "cpu_high_alert"
  }
}
resource "aws_sns_topic_subscription" "sub_email" {
  topic_arn = aws_sns_topic.cpu_high_alert.arn
  endpoint  = "manthansawant456@gmail.com"
  protocol  = "email"
}

resource "aws_cloudwatch_metric_alarm" "asg_cpu_high" {
  alarm_name          = "cpu_high_alert"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  comparison_operator = "GreaterThanThreshold"
  statistic           = "Average"
  evaluation_periods  = 2
  period              = 300
  threshold           = 70
  dimensions = {
    autoscaling_group_name = aws_autoscaling_group.auto_scale_group.name
  }

  alarm_actions = [aws_sns_topic.cpu_high_alert.arn]
}
