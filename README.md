AWS Highly Available Web Architecture with Auto Scaling & Monitoring (Terraform)
📌 Project Overview

This project demonstrates a production-style AWS infrastructure deployed using Terraform, implementing:

High Availability across 3 Availability Zones

Application Load Balancer (ALB)

Auto Scaling Group (ASG)

CPU-based automatic scaling

CloudWatch monitoring

SNS email alert notifications

Infrastructure as Code (IaC)

The entire architecture is fully automated using Terraform and designed to simulate a real-world DevOps production environment.

Technologies Used

Terraform

AWS VPC

EC2

Application Load Balancer

Auto Scaling Group

Launch Template

CloudWatch

SNS

Linux (Apache Web Server)

Infrastructure Components
🔹 Networking

Custom VPC

3 Public Subnets (across 3 AZ)

Internet Gateway

Route Table with public access

Security Groups

🔹 Compute Layer

Launch Template

Auto Scaling Group

Minimum: 2 instances

Maximum: 5 instances

Desired: 2 instances

🔹 Load Balancing

Application Load Balancer

Target Group with health checks

Listener on port 80

🔹 Monitoring & Alerts

CloudWatch CPU Utilization Alarm

Target Tracking Scaling Policy (80% CPU)

SNS Topic

Email Notification for High CPU Usage

Monitoring & Notification Flow

CloudWatch monitors EC2 CPU utilization

If CPU > 70% (configured threshold)

CloudWatch Alarm triggers

SNS sends email notification

Auto Scaling adjusts capacity if required

What This Project Demonstrates

This project showcases:

Real-world cloud architecture design

Production-level scalability concepts

Automated infrastructure provisioning

Monitoring and observability integration

DevOps mindset with automation-first approach

Future Improvements

Remote backend (S3 + DynamoDB)

HTTPS using ACM

Private subnets with NAT Gateway

CI/CD pipeline integration

Dockerized application deployment

Terraform modules structure
