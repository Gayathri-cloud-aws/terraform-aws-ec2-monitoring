resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "gayathri-devops-ec2-dev-high-cpu"
  alarm_description   = "EC2 CPU utilization exceeds 80 percent"
  namespace           = "AWS/EC2"
  metric_name         = "CPUUtilization"
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  statistic           = "Average"
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  treat_missing_data  = "missing"

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  tags = {
    Project     = "gayathri-devops-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
resource "aws_cloudwatch_metric_alarm" "high_memory" {
  alarm_name          = "gayathri-devops-ec2-dev-high-memory"
  alarm_description   = "EC2 memory utilization exceeds 80 percent"
  namespace           = "CWAgent"
  metric_name         = "mem_used_percent"
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  treat_missing_data  = "missing"

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  tags = {
    Project     = "gayathri-devops-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
resource "aws_cloudwatch_metric_alarm" "high_disk" {
  alarm_name          = "gayathri-devops-ec2-dev-high-disk"
  alarm_description   = "Root filesystem utilization exceeds 80 percent"
  namespace           = "CWAgent"
  metric_name         = "disk_used_percent"
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  treat_missing_data  = "missing"

  dimensions = {
    InstanceId = aws_instance.web.id
    path       = "/"
    fstype     = "xfs"
  }

  tags = {
    Project     = "gayathri-devops-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
resource "aws_cloudwatch_metric_alarm" "instance_status_failed" {
  alarm_name          = "gayathri-devops-ec2-dev-status-check-failed"
  alarm_description   = "EC2 status check failure detected"
  namespace           = "AWS/EC2"
  metric_name         = "StatusCheckFailed"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  threshold           = 1
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  treat_missing_data  = "missing"

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  tags = {
    Project     = "gayathri-devops-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}