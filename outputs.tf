output "ami_id" {
  description = "Selected Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}

output "ami_name" {
  description = "Selected AMI name"
  value       = data.aws_ami.amazon_linux.name
}

output "ami_creation_date" {
  description = "AMI creation date"
  value       = data.aws_ami.amazon_linux.creation_date
}

output "ami_architecture" {
  description = "Selected AMI processor architecture"
  value       = data.aws_ami.amazon_linux.architecture
}

output "available_zones" {
  description = "Available AWS Availability Zones"
  value       = data.aws_availability_zones.available.names
}

output "selected_availability_zone" {
  description = "Availability Zone selected for EC2 deployment"
  value       = data.aws_availability_zones.available.names[0]
}
output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}
output "web_security_group_id" {
  description = "ID of the EC2 web security group"
  value       = aws_security_group.web.id
}

output "web_security_group_name" {
  description = "Name of the EC2 web security group"
  value       = aws_security_group.web.name
}
output "ec2_iam_role_name" {
  description = "IAM role assigned to EC2"
  value       = aws_iam_role.ec2_role.name
}

output "ec2_iam_role_arn" {
  description = "ARN of the EC2 IAM role"
  value       = aws_iam_role.ec2_role.arn
}

output "ec2_instance_profile_name" {
  description = "IAM instance profile name"
  value       = aws_iam_instance_profile.ec2_profile.name
}
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Public IPv4 address of EC2"
  value       = aws_instance.web.public_ip
}

output "ec2_private_ip" {
  description = "Private IPv4 address of EC2"
  value       = aws_instance.web.private_ip
}

output "ec2_public_dns" {
  description = "Public DNS hostname of EC2"
  value       = aws_instance.web.public_dns
}

output "ec2_instance_type" {
  description = "EC2 instance type"
  value       = aws_instance.web.instance_type
}

output "application_url" {
  description = "URL of the deployed Nginx application"
  value       = "http://${aws_instance.web.public_ip}"
}

output "ssm_connection_command" {
  description = "Command to connect through Session Manager"
  value       = "aws ssm start-session --target ${aws_instance.web.id} --profile ${var.aws_profile} --region ${var.aws_region}"
}
output "nginx_access_log_group" {
  description = "CloudWatch log group for Nginx access logs"
  value       = aws_cloudwatch_log_group.nginx_access.name
}

output "nginx_error_log_group" {
  description = "CloudWatch log group for Nginx error logs"
  value       = aws_cloudwatch_log_group.nginx_error.name
}