output "name" {
  description = "ECS service name"
  value       = aws_ecs_service.this.name
}

output "arn" {
  description = "ECS service ARN"
  value       = aws_ecs_service.this.arn
}
