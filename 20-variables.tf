variable "name" {
  description = "Name of the resource"
  type        = string
  nullable    = false
}

variable "container_name" {
  description = "Name of the ECS container"
  type        = string
  default     = null
  nullable    = true
}

variable "cluster_id" {
  description = "ID or ARN of the ECS cluster to deploy the service into"
  type        = string
  nullable    = false
}

variable "task_definition" {
  description = "ARN of the task definition"
  type        = string
  nullable    = false
}

variable "port" {
  description = "Local port of the container"
  type        = number
  nullable    = false
}

variable "target_group_arn" {
  description = "ARN of the target group for the containers"
  type        = string
  nullable    = false
}

variable "subnets" {
  description = "Subnets to create the containers in"
  type        = list(string)
  nullable    = false
}

variable "security_groups" {
  description = "A list of security group IDs associated with the container"
  type        = list(string)
  nullable    = false
}

variable "task_count" {
  description = "Number of containers to run"
  type        = number
  nullable    = false
}

variable "assign_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = false
  nullable    = false
}

variable "grace_period" {
  description = "The grace period for the ECS tasks"
  type        = number
  default     = 0
  nullable    = false
}

variable "wait_for_steady_state" {
  description = "Blocks the apply until the service reaches a steady state"
  type        = bool
  default     = true
  nullable    = false
}

variable "tags" {
  description = "Tags to apply to the ECS resources"
  type        = map(any)
  default     = {}
  nullable    = false
}
