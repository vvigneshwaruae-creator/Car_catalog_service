resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "car-catalog-dashboard"
  dashboard_body = file("${path.module}/dashboard.json")
}

resource "aws_cloudwatch_metric_alarm" "ecs_cpu_high" {
  alarm_name          = "ecs-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "ECS CPU > 80%"
  alarm_actions       = [var.sns_topic_arn]
  dimensions = {
    ClusterName = var.cluster_name
    ServiceName = var.service_name
  }
}
