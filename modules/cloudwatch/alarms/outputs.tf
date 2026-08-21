output "alarm_arns" {
  description = "List of ARNs of all CloudWatch alarms created"
  value = [
    aws_cloudwatch_metric_alarm.ec2_cpu_utilization.arn,
    aws_cloudwatch_metric_alarm.ec2_status_check_failed.arn,
    aws_cloudwatch_metric_alarm.ec2_mem_used_percent.arn,
    aws_cloudwatch_metric_alarm.ec2_disk_used_percent.arn,
    aws_cloudwatch_metric_alarm.alb_5xx_count.arn,
    aws_cloudwatch_metric_alarm.alb_target_response_time.arn,
    aws_cloudwatch_metric_alarm.lambda_errors.arn,
    aws_cloudwatch_metric_alarm.lambda_throttles.arn,
    aws_cloudwatch_metric_alarm.rds_database_connections.arn,
    aws_cloudwatch_metric_alarm.rds_read_latency.arn,
  ]
}

output "alarm_names" {
  description = "List of names of all CloudWatch alarms created"
  value = [
    aws_cloudwatch_metric_alarm.ec2_cpu_utilization.alarm_name,
    aws_cloudwatch_metric_alarm.ec2_status_check_failed.alarm_name,
    aws_cloudwatch_metric_alarm.ec2_mem_used_percent.alarm_name,
    aws_cloudwatch_metric_alarm.ec2_disk_used_percent.alarm_name,
    aws_cloudwatch_metric_alarm.alb_5xx_count.alarm_name,
    aws_cloudwatch_metric_alarm.alb_target_response_time.alarm_name,
    aws_cloudwatch_metric_alarm.lambda_errors.alarm_name,
    aws_cloudwatch_metric_alarm.lambda_throttles.alarm_name,
    aws_cloudwatch_metric_alarm.rds_database_connections.alarm_name,
    aws_cloudwatch_metric_alarm.rds_read_latency.alarm_name,
  ]
}
