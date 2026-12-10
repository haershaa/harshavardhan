output "load_balancer_dns_name" {
  description = "DNS name of the public application load balancer."
  value       = aws_lb.app.dns_name
}

output "database_endpoint" {
  description = "Private RDS endpoint; do not publish credentials."
  value       = aws_db_instance.main.address
}

output "alerts_topic_arn" {
  description = "SNS topic for operational alerts."
  value       = aws_sns_topic.alerts.arn
}
