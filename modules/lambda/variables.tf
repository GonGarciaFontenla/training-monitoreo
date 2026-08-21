variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
  default     = "practice-function"
}

variable "runtime" {
  description = "Lambda runtime"
  type        = string
  default     = "python3.12"
}

variable "handler" {
  description = "Lambda handler"
  type        = string
  default     = "handler.lambda_handler"
}
