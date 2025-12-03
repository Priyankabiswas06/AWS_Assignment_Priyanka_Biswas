#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
cat > /var/www/html/index.html <<EOF
<html>
  <body>
    <h1>Welcome from Auto Scaling Instance</h1>
    <p>Instance ID: ${INSTANCE_ID}</p>
    <p>Private IP: ${PRIVATE_IP}</p>
  </body>
</html>
EOF
