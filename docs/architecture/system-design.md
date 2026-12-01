# TrendStore - System Design

## 1. Project Overview

TrendStore is a containerized web application deployed on
Amazon EKS using Terraform, Docker, Kubernetes and Jenkins.

The project implements automated CI/CD, scalable application
deployment, AWS infrastructure management and centralized
monitoring using Amazon CloudWatch.

## 2. Technology Stack

- Application: TrendStore
- Source Control: GitHub
- Containerization: Docker
- Container Registry: Docker Hub
- Infrastructure as Code: Terraform
- Cloud Platform: AWS
- Container Orchestration: Amazon EKS
- CI/CD: Jenkins
- Deployment: Kubernetes
- Monitoring: Amazon CloudWatch
- Notifications: Amazon SNS
- Logging: CloudWatch Logs and Fluent Bit

## 3. Architecture Components

### Source Control

GitHub stores the application source code, Dockerfile,
Kubernetes manifests and Jenkins pipeline.

Repository:
https://github.com/Shabarirajan07/TrendStore

### CI/CD

Jenkins checks out the GitHub repository, builds the Docker
image, pushes it to Docker Hub and deploys the application
to Amazon EKS.

Jenkins uses an EC2 IAM instance role for AWS authentication
and securely stored Jenkins credentials for Docker Hub access.

### Infrastructure

Terraform provisions the AWS VPC, networking, IAM roles,
Jenkins EC2 instance, EKS cluster and managed worker nodes.

The infrastructure includes:
- AWS VPC and subnets
- Internet Gateway and route tables
- Jenkins EC2 instance
- Amazon EKS control plane
- EKS managed node group with two worker nodes
- IAM roles and security groups

### Application Deployment

Kubernetes Deployment manages two TrendStore application
replicas across the EKS worker nodes.

A Kubernetes Service of type LoadBalancer exposes the
application externally through an AWS Elastic Load Balancer.

### Monitoring and Logging

Amazon CloudWatch provides centralized monitoring for
the TrendStore EKS environment.

CloudWatch Observability EKS add-on provides:
- CloudWatch Agent for metrics collection
- Fluent Bit for container log collection
- Observability controller

Container Insights monitors:
- Worker-node CPU utilization
- Worker-node memory utilization
- Pod CPU utilization
- Pod memory utilization
- Cluster node count
- Running pod count
- Container restart count

CloudWatch Logs collects application, host, dataplane,
performance and EKS control-plane logs.

CloudWatch Alarms monitor worker-node CPU and memory
utilization. Amazon SNS sends email notifications when
configured alarms enter the ALARM state.

## 4. Application Container Flow

GitHub
  -> Jenkins
  -> Docker Build
  -> Docker Hub
  -> Amazon EKS
  -> Kubernetes Deployment
  -> TrendStore Pods
  -> AWS LoadBalancer
  -> End Users

## 5. Monitoring Flow

Amazon EKS
  -> CloudWatch Agent
  -> CloudWatch Container Insights
  -> CloudWatch Metrics
  -> CloudWatch Dashboard
  -> CloudWatch Alarms
  -> Amazon SNS
  -> Email Notifications

Application and infrastructure logs:
Kubernetes Pods and Worker Nodes
  -> Fluent Bit
  -> CloudWatch Logs

EKS control-plane logs:
Amazon EKS
  -> CloudWatch Logs

## 6. Security

- IAM roles for AWS service access.
- Jenkins SSH access restricted to administrator IP.
- EKS API access restricted through public endpoint CIDRs.
- Jenkins-to-EKS access controlled through IAM and EKS access policies.
- Docker Hub credentials stored in Jenkins Credentials.
- Kubernetes deployment managed through IAM-based EKS access.
- EKS security groups restrict cluster API traffic.
- Terraform state and sensitive credentials are excluded from Git.

## 7. Infrastructure Management

Terraform manages infrastructure configuration.
Kubernetes manifests manage application deployment.
Jenkins automates application build and deployment.
Amazon CloudWatch provides monitoring, logging and alarms.
Amazon SNS delivers monitoring notifications.

## 8. Deployment Status

- Jenkins CI/CD pipeline: Successfully executed.
- Docker image: Successfully pushed to Docker Hub.
- EKS cluster: Active.
- Worker nodes: Two nodes.
- TrendStore replicas: Two running pods.
- Kubernetes LoadBalancer: Created.
- CloudWatch Observability add-on: Active.
- CloudWatch dashboard: Created.
- CPU and memory alarms: Four configured and verified.
- SNS email subscription: Confirmed.
- CloudWatch application logs: Verified.
