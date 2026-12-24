#!/bin/bash

set -euo pipefail

# Configure deployment logging
exec > >(tee -a /var/log/userdata.log) 2>&1

echo "========================================"
echo "Deployment started: $(date)"
echo "Project: ${project_name}"
echo "Environment: ${environment}"
echo "========================================"

# Install Nginx
echo "Installing Nginx..."
dnf install -y nginx

# Deploy application
echo "Deploying application..."

cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CloudOps DevOps Project</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #0f172a;
            color: white;
            text-align: center;
            padding: 60px;
        }
        .container {
            background-color: #1e293b;
            padding: 40px;
            border-radius: 15px;
            max-width: 700px;
            margin: auto;
        }
        h1 {
            color: #38bdf8;
        }
        .success {
            color: #4ade80;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>CloudOps DevOps Project 03</h1>
        <h2>Automated EC2 Deployment</h2>
        <p>Project: ${project_name}</p>
        <p>Environment: ${environment}</p>
        <p>Operating System: Amazon Linux 2023</p>
        <p>Web Server: Nginx</p>
        <p>Infrastructure: Terraform</p>
        <h2 class="success">Deployment Successful</h2>
        <p>Developed by Gayathri P.</p>
    </div>
</body>
</html>
EOF

# Validate Nginx configuration
echo "Validating Nginx configuration..."
nginx -t

# Enable and start Nginx
echo "Starting Nginx service..."
systemctl enable --now nginx

# Verify service status
echo "Checking Nginx service..."
systemctl is-active nginx

# Verify application health
echo "Performing application health check..."
curl --fail --silent --show-error http://localhost/
# Install CloudWatch Agent
echo "Installing CloudWatch Agent..."
dnf install -y amazon-cloudwatch-agent

# Create CloudWatch configuration directory
mkdir -p /opt/aws/amazon-cloudwatch-agent/etc

# Write CloudWatch Agent configuration
echo "Writing CloudWatch Agent configuration..."

cat > /opt/aws/amazon-cloudwatch-agent/etc/cloudwatch-agent.json <<'CWCONFIG'
${cloudwatch_config}
CWCONFIG

# Configure and start CloudWatch Agent
echo "Starting CloudWatch Agent..."

/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
  -a fetch-config \
  -m ec2 \
  -c file:/opt/aws/amazon-cloudwatch-agent/etc/cloudwatch-agent.json \
  -s

# Enable CloudWatch Agent at boot
systemctl enable amazon-cloudwatch-agent

# Verify CloudWatch Agent status
systemctl is-active amazon-cloudwatch-agent

echo "CloudWatch Agent configuration completed."

echo ""
echo "========================================"
echo "Deployment completed: $(date)"
echo "========================================"