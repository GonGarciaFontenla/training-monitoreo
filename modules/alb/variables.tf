variable "vpc_id" {
  description = "VPC ID where ALB resources are deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the ALB"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID for the ALB"
  type        = string
}

variable "target_instance_id" {
  description = "Target EC2 instance ID for target group attachment"
  type        = string
}
