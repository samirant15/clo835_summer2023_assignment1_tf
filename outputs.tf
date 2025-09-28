output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.app.public_ip
}

output "ecr_webapp_url" {
  description = "Webapp ECR repo URL"
  value       = aws_ecr_repository.webapp.repository_url
}

output "ecr_mysql_url" {
  description = "MySQL ECR repo URL"
  value       = aws_ecr_repository.mysql.repository_url
}
