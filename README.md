# aws-ecs-service

Creates an ECS service against an existing cluster and task definition.

## Usage

```hcl
module "ecs_service" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-service.git?ref=v0.1.0"

  name = # required
  cluster_id = # required
  task_definition = # required
  port = # required
  target_group_arn = # required
}
```

## Requirements

| Name | Version |
|---|---|
| OpenTofu / Terraform | >= 1.10.0, < 2.0.0 |
| AWS provider | ~> 6.0 |

## Resources

- `aws_ecs_service.this`

## Inputs

| Name | Description | Type | Required |
|---|---|---|---|
| `name` | Name of the resource | `string` | yes |
| `container_name` | Name of the ECS container | `string` | no |
| `cluster_id` | ID or ARN of the ECS cluster to deploy the service into | `string` | yes |
| `task_definition` | ARN of the task definition | `string` | yes |
| `port` | Local port of the container | `number` | yes |
| `target_group_arn` | ARN of the target group for the containers | `string` | yes |
| `subnets` | Subnets to create the containers in | `list(string)` | yes |
| `security_groups` | A list of security group IDs associated with the container | `list(string)` | yes |
| `task_count` | Number of containers to run | `number` | yes |
| `assign_public_ip` | Whether to assign a public IP | `bool` | no |
| `grace_period` | The grace period for the ECS tasks | `number` | no |
| `wait_for_steady_state` | n/a | `bool` | no |
| `tags` | Tags to apply to the ECS resources | `map(any)` | no |

## Outputs

| Name | Description |
|---|---|
| `name` | ECS service name |
| `arn` | ECS service ARN |

## Limitations

Provider configuration is supplied by the caller; this module declares its requirements
but configures no provider of its own.
