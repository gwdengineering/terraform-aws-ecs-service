# aws-ecs-service

Creates one Fargate ECS service against an existing cluster, task definition,
and target group. The service is always behind a load balancer.

## Usage

```hcl
module "checkout_service" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-service.git?ref=v0.1.0"

  name            = "checkout-api"
  cluster_id      = module.platform_cluster.id
  task_definition = module.checkout_task.qualified_arns["blue"]

  port             = 8080
  target_group_arn = module.api_target_group.arn

  subnets         = ["subnet-0123456789abcdef0", "subnet-0123456789abcdef1"]
  security_groups = [module.app_sg.security_group_id]
  task_count      = 2

  grace_period = 60

  tags = {
    Environment = "production"
  }
}
```

Where the container inside the task definition is named differently from the
service:

```hcl
module "worker_service" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-service.git?ref=v0.1.0"

  name           = "worker"
  container_name = "worker-app"

  cluster_id      = module.platform_cluster.id
  task_definition = module.worker_task.qualified_arns["default"]

  port             = 9000
  target_group_arn = module.worker_target_group.arn

  subnets         = ["subnet-0123456789abcdef0"]
  security_groups = [module.app_sg.security_group_id]
  task_count      = 1
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.10.0, < 2.0.0 |
| aws | ~> 6.0 |

## Providers

| Name | Version |
|------|---------|
| aws | ~> 6.0 |

## Modules

No modules.

## Resources

- [`aws_ecs_service.this`](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecs_service)

## Data Sources

This module reads no data sources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| assign_public_ip | Whether to assign a public IP | `bool` | `false` | no |
| cluster_id | ID or ARN of the ECS cluster to deploy the service into | `string` | n/a | yes |
| container_name | Name of the ECS container | `string` | `null` | no |
| grace_period | The grace period for the ECS tasks | `number` | `0` | no |
| name | Name of the resource | `string` | n/a | yes |
| port | Local port of the container | `number` | n/a | yes |
| security_groups | A list of security group IDs associated with the container | `list(string)` | n/a | yes |
| subnets | Subnets to create the containers in | `list(string)` | n/a | yes |
| tags | Tags to apply to the ECS resources | `map(any)` | `{}` | no |
| target_group_arn | ARN of the target group for the containers | `string` | n/a | yes |
| task_count | Number of containers to run | `number` | n/a | yes |
| task_definition | ARN of the task definition | `string` | n/a | yes |
| wait_for_steady_state | Blocks the apply until the service reaches a steady state | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| arn | ECS service ARN |
| name | ECS service name |
<!-- END_TF_DOCS -->

## Behaviour

- `container_name` falls back to `name`. Set it where the container inside the
  task definition is named differently from the service, since the load
  balancer block must name a container that the task definition actually
  declares.
- `wait_for_steady_state` defaults to true, so the apply blocks until ECS
  reports the deployment stable. A task that crashes on start leaves the apply
  waiting rather than failing quickly, until the provider's timeout expires.
- `grace_period` defaults to 0. With a load balancer attached that gives a task
  no startup allowance, so a container slow to pass its first health check is
  killed and replaced in a loop. Set it to cover the real startup time.
- `tags_all` is in `ignore_changes`. Tags are applied when the service is
  created and never reconciled afterwards, so editing `tags` on an existing
  service has no effect and produces no plan diff.
- `availability_zone_rebalancing` is enabled, so ECS may stop and restart tasks
  to even them out across the subnets' availability zones.

## Limitations

- Fargate only. `launch_type` is hardcoded, so there is no capacity provider
  strategy and no way to reach Fargate Spot.
- A load balancer is mandatory. The `load_balancer` block is always written, so
  `target_group_arn` and `port` are required even for a service that has no
  business being behind one, such as a queue worker.
- One target group. A service fronted by several target groups cannot be
  expressed.
- No deployment circuit breaker and no explicit deployment controller, so
  failed deployments roll forward under the ECS default rather than rolling
  back.
- Service discovery (`service_registries`) and Service Connect are out of
  scope.
- No autoscaling. `task_count` sets a fixed desired count, and an
  `aws_appautoscaling_target` attached elsewhere will fight this module's plan
  on every apply.
- `tags` is typed `map(any)` rather than `map(string)`.

## Examples

This module ships no `example/` directory. See [Usage](#usage) above.
