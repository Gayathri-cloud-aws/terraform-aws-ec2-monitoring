resource "aws_instance" "web" {

  # EC2 Configuration
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  # Network Configuration
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  # IAM Instance Profile
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  # Automated Application and Monitoring Deployment
  user_data = templatefile(
    "${path.module}/scripts/userdata.sh",
    {
      project_name      = var.project_name
      environment       = var.environment
      cloudwatch_config = file("${path.module}/scripts/cloudwatch-agent.json")
    }
  )

  user_data_replace_on_change = true

  # Root EBS Volume
  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.root_volume_size
    encrypted             = true
    delete_on_termination = true
  }

  # Secure Instance Metadata - IMDSv2
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }

  # CPU Credit Configuration
  credit_specification {
    cpu_credits = "standard"
  }

  # Basic CloudWatch Monitoring
  monitoring = false

  # Explicit Dependencies
  depends_on = [
    aws_iam_role_policy_attachment.ssm,
    aws_iam_role_policy_attachment.cloudwatch_agent,
    aws_route.internet_access,
    aws_route_table_association.public,
    aws_vpc_security_group_ingress_rule.http,
    aws_vpc_security_group_egress_rule.outbound
  ]

  # Resource Tags
  tags = {
    Name = "${local.name_prefix}-web-server"
  }
}