# TrendStore – AWS DevOps CI/CD Project

## Project Overview

TrendStore is a DevOps project that demonstrates how to containerize and deploy a prebuilt web application using AWS, Docker, Jenkins, Terraform and Kubernetes.

The project implements an automated CI/CD pipeline that builds a Docker image, pushes it to Docker Hub and deploys the application to Amazon Elastic Kubernetes Service (EKS).

Amazon CloudWatch provides centralized monitoring, metrics, logging and alarms.

## Technology Stack

| Component | Technology |
|---|---|
| Cloud Platform | Amazon Web Services (AWS) |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Registry | Docker Hub |
| CI/CD | Jenkins |
| Container Orchestration | Amazon EKS |
| Deployment | Kubernetes |
| Source Control | GitHub |
| Monitoring | Amazon CloudWatch |
| Log Collection | Fluent Bit |
| Notifications | Amazon SNS |
| Web Server | Nginx |

## Architecture Overview

The project follows this deployment flow:

```text
GitHub Repository
       |
       v
     Jenkins
       |
       v
  Docker Build
       |
       v
   Docker Hub
       |
       v
   Amazon EKS
       |
       v
Kubernetes Deployment
       |
       v
 TrendStore Pods
       |
       v
 AWS LoadBalancer
       |
       v
     Users
```

Monitoring flow:

```text
Amazon EKS
     |
     v
CloudWatch Agent
     |
     v
CloudWatch Container Insights
     |
     v
CloudWatch Metrics and Logs
     |
     v
CloudWatch Dashboard and Alarms
     |
     v
Amazon SNS Email Notifications
```

## AWS Infrastructure

Terraform provisions and manages the AWS infrastructure.

The infrastructure includes:

- Amazon VPC and subnets.
- Internet Gateway and route tables.
- Jenkins EC2 instance.
- Amazon EKS cluster.
- EKS managed node group with two worker nodes.
- IAM roles and policies.
- Security groups and networking rules.

**AWS Region:** `ap-south-1` (Mumbai)

**EKS Cluster:** `trendstore-eks`

## Docker Containerization

The application uses a Dockerfile based on Nginx Alpine.

The prebuilt frontend files from the `dist/` directory are copied into the Nginx web root.

Docker image:

`shabarirajan/trendstore:latest`

Docker is used to package the application into a deployable container image.

## Jenkins CI/CD Pipeline

Jenkins automates the application deployment process.

Pipeline stages:

1. Checkout source code from GitHub.
2. Build the Docker image.
3. Tag the Docker image.
4. Authenticate with Docker Hub using Jenkins Credentials.
5. Push the image to Docker Hub.
6. Configure access to Amazon EKS.
7. Apply Kubernetes manifests.
8. Update the deployment image.
9. Verify the Kubernetes rollout.

The Jenkins pipeline is defined in the root `Jenkinsfile`.

**Jenkins Job:** `TrendStore-CI-CD`

## Kubernetes Deployment

The application is deployed on Amazon EKS using Kubernetes manifests.

Deployment configuration:

- Deployment name: `trendstore`
- Desired replicas: 2
- Container port: 80
- Service name: `trendstore-service`
- Service type: `LoadBalancer`

Kubernetes manages the application replicas and provides external access through an AWS load balancer.

## AWS CloudWatch Monitoring

Amazon CloudWatch is used for infrastructure and application monitoring.

The Amazon CloudWatch Observability EKS add-on provides:

- CloudWatch Agent for metrics collection.
- Fluent Bit for container log collection.
- CloudWatch Container Insights.

Monitoring includes:

- Worker-node CPU utilization.
- Worker-node memory utilization.
- Pod CPU and memory utilization.
- Cluster node count.
- Running pod count.
- Container restart count.
- Application and infrastructure logs.

**Dashboard:** `TrendStore-Monitoring-Dashboard`

Four CloudWatch alarms monitor CPU and memory utilization across the two worker nodes.

Amazon SNS sends email notifications when configured alarms enter the ALARM state.

## Application Files

The repository contains a prebuilt frontend application inside the `dist/` directory.

It includes production-ready:

- HTML files.
- CSS files.
- JavaScript files.
- Images, fonts and other assets.

The repository does not contain `package.json`, `node_modules` or application development source code because it contains the compiled production build rather than the original frontend source project.

No frontend build process is required for deployment.

## Project Directory Structure

```text
TrendStore/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── Jenkinsfile
├── dist/
├── terraform/
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── jenkins/
├── monitoring/
└── docs/
    ├── architecture/
    ├── screenshots/
    └── file-management.md
```

## Security Practices

- AWS resources use IAM roles where configured.
- Jenkins SSH access is restricted to the administrator IP.
- Jenkins credentials are stored in Jenkins Credentials Manager.
- Private SSH keys are not committed to GitHub.
- Terraform state and plan files are excluded from Git.
- Kubernetes access is managed through IAM and EKS access policies.
- Security groups control network access.

## Deployment Verification

The following project components have been implemented and verified:

- Terraform-managed AWS infrastructure.
- Active Amazon EKS cluster.
- Two running EKS worker nodes.
- Docker image pushed to Docker Hub.
- Successful Jenkins CI/CD pipeline execution.
- Two running TrendStore application pods.
- Kubernetes LoadBalancer service created.
- Application accessible through the load balancer.
- CloudWatch Observability add-on active.
- CloudWatch dashboard created.
- Four CPU and memory alarms configured.
- SNS email subscription confirmed.
- Application logs visible in CloudWatch Logs.

## Application URLs

- **Docker Hub:** https://hub.docker.com/r/shabarirajan/trendstore
- **Kubernetes Application:** http://a93b51bd8f50a4da19cad690290ba39f-1611172807.ap-south-1.elb.amazonaws.com
- **AWS Load Balancer:** http://a93b51bd8f50a4da19cad690290ba39f-1611172807.ap-south-1.elb.amazonaws.com
- **GitHub:** https://github.com/Shabarirajan07/TrendStore

## Documentation

- [System Design](docs/architecture/system-design.md)
- [File Management](docs/file-management.md)
- [Monitoring Documentation](monitoring/README.md)

---

