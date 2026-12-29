output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "instance_id" {
  description = "ID of the application EC2 instance (used with Session Manager)"
  value       = aws_instance.web.id
}

output "db_address" {
  description = "Private DNS name of the RDS instance"
  value       = aws_db_instance.postgres.address
}

output "db_master_secret_arn" {
  description = "Secrets Manager secret with the RDS master credentials"
  value       = aws_db_instance.postgres.master_user_secret[0].secret_arn
}
