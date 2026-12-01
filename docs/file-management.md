# TrendStore - Project File Management

## Project Directory Structure

TrendStore/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── Jenkinsfile
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── terraform.tfvars
│   ├── README.md
│   ├── modules/
│   └── environments/
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
├── jenkins/
│   ├── install.sh
│   └── install-kubectl.sh
├── monitoring/
│   └── README.md
└── docs/
    ├── architecture/
    │   └── system-design.md
    ├── screenshots/
    └── file-management.md

## Directory Responsibilities

- Root: Docker configuration, Git configuration and Jenkins pipeline.
- terraform/: AWS infrastructure as code, provider settings, variables and outputs.
- k8s/: Kubernetes Deployment and Service manifests.
- jenkins/: Jenkins installation and bootstrap scripts.
- monitoring/: AWS CloudWatch monitoring documentation.
- docs/: Architecture documentation, file-management documentation and screenshots.

## File Management Rules

1. Never commit AWS credentials or private keys.
2. Never commit Terraform state files or plan files.
3. Keep environment-specific configuration organized.
4. Store Kubernetes manifests in k8s/.
5. Store infrastructure definitions in terraform/.
6. Store screenshots in docs/screenshots/.
7. Store Jenkins credentials in Jenkins Credentials Manager.
8. Store container images in Docker Hub.
9. Review files for secrets before pushing to GitHub.

## Git Exclusions

Do not commit:
- .env files containing secrets.
- Private key files such as *.pem.
- The Terraform working directory .terraform/.
- Terraform state files (*.tfstate and *.tfstate.*).
- Terraform plan files (*.tfplan).

Commit .terraform.lock.hcl to maintain consistent Terraform provider versions.

## Terraform State Protection

Terraform state files may contain sensitive infrastructure information. They must not be committed to GitHub. Use secure remote state management for shared or production infrastructure.

## Credentials Management

- AWS access uses IAM roles where configured.
- Docker Hub credentials are stored in Jenkins Credentials Manager.
- Private SSH keys remain outside the Git repository.
- Sensitive configuration values must not be hardcoded in source files.
