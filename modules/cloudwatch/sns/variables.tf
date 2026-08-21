variable "topic_name" {
  description = "Name of the SNS topic for alerts"
  type        = string
  default     = "cloudwatch-lab-alerts"
}

variable "alert_email" {
  description = "Email address to receive CloudWatch alert notifications"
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
