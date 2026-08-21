variable "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  type        = string
  default     = "cloudwatch-lab"
}

variable "aws_region" {
  description = "AWS Region for dashboard metrics"
  type        = string
  default     = "us-east-1"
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

variable "alarm_arns" {
  description = "List of alarm ARNs to display in the alarm status widget"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "practice"
    Project     = "cloudwatch-lab"
  }
}
