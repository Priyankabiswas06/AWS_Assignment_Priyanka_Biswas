This task focuses on deploying a highly available architecture on AWS using Terraform.
I designed a VPC with public and private subnets, an Internet-facing Application Load Balancer (ALB), and an Auto Scaling Group (ASG) that launches EC2 instances inside private subnets.
Traffic first hits the ALB in the public subnet and then gets forwarded to healthy EC2 instances in the private subnets.
A NAT Gateway is used so that private EC2 instances can download updates without exposing them to the internet.
Terraform is used to automate the entire setup, including creation, scaling, and cleanup of resources.
