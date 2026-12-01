output "vpc_id" {
  description = "TrendStore VPC ID"
  value       = aws_vpc.trendstore.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.trendstore.id
}

output "jenkins_instance_id" {
  description = "Jenkins EC2 instance ID"
  value       = aws_instance.jenkins.id
}

output "jenkins_public_ip" {
  description = "Jenkins public IP"
  value       = aws_instance.jenkins.public_ip
}

output "jenkins_public_dns" {
  description = "Jenkins public DNS"
  value       = aws_instance.jenkins.public_dns
}

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.trendstore.name
}
