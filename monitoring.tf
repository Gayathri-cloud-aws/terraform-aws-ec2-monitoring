# CloudWatch Agent IAM permissions

resource "aws_iam_role_policy_attachment" "cloudwatch_agent" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

# Nginx access log group

resource "aws_cloudwatch_log_group" "nginx_access" {
  name              = "/devops/project-03/nginx/access"
  retention_in_days = 1

  tags = {
    Name        = "nginx-access-logs"
    Project     = "project-03-aws-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

# Nginx error log group

resource "aws_cloudwatch_log_group" "nginx_error" {
  name              = "/devops/project-03/nginx/error"
  retention_in_days = 1

  tags = {
    Name        = "nginx-error-logs"
    Project     = "project-03-aws-ec2"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}