
resource "aws_ecs_service" "this" {
  name                              = var.name
  cluster                           = var.cluster_id
  task_definition                   = var.task_definition
  desired_count                     = var.task_count
  health_check_grace_period_seconds = var.grace_period
  launch_type                       = "FARGATE"
  availability_zone_rebalancing     = "ENABLED"

  wait_for_steady_state = var.wait_for_steady_state

  network_configuration {
    security_groups  = var.security_groups
    subnets          = var.subnets
    assign_public_ip = var.assign_public_ip
  }

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = coalesce(var.container_name, var.name)
    container_port   = var.port
  }

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )

  lifecycle {
    ignore_changes = [tags_all]
  }
}
