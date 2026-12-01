variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "trendstore"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the TrendStore VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones for the VPC"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "eks_cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "trendstore-eks"
}

variable "node_instance_types" {
  description = "EKS worker node instance types"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_desired_size" {
  description = "Desired EKS worker node count"
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum EKS worker node count"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum EKS worker node count"
  type        = number
  default     = 2
}

variable "jenkins_key_name" {
  description = "Existing AWS EC2 key pair for Jenkins"
  type        = string
  default     = "aws_task_4"
}

variable "jenkins_instance_type" {
  description = "Jenkins EC2 instance type"
  type        = string
  default     = "t3.medium"
}
