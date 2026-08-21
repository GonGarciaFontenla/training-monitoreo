variable "sns_topic_arn" {
  description = "ARN of the SNS topic to send alarm notifications to"
  type        = string
}

variable "ec2_instance_id" {
  description = "EC2 instance ID to monitor"
  type        = string
}

variable "alb_arn" {
  description = "ARN of the Application Load Balancer to monitor"
  type        = string
}

variable "lambda_function_name" {
  description = "Lambda function name to monitor"
  type        = string
}

variable "rds_instance_id" {
  description = "RDS DB instance identifier to monitor"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "practice"
    Project     = "cloudwatch-lab"
  }
}
