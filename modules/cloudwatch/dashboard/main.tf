locals {
  alb_arn_suffix = replace(var.alb_arn, "/.*loadbalancer\\//", "")
}

resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = var.dashboard_name

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization", "InstanceId", var.ec2_instance_id, { stat = "Average", period = 300 }],
            ["CWAgent", "mem_used_percent", "InstanceId", var.ec2_instance_id, { stat = "Average", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "EC2: CPU & Memory Utilization"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 0
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["CWAgent", "disk_used_percent", "InstanceId", var.ec2_instance_id, "path", "/", { stat = "Average", period = 300 }],
            ["AWS/EC2", "NetworkIn", "InstanceId", var.ec2_instance_id, { stat = "Average", period = 300 }],
            ["AWS/EC2", "NetworkOut", "InstanceId", var.ec2_instance_id, { stat = "Average", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "EC2: Disk & Network"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/ApplicationELB", "RequestCount", "LoadBalancer", local.alb_arn_suffix, { stat = "Sum", period = 300 }],
            ["AWS/ApplicationELB", "TargetResponseTime", "LoadBalancer", local.alb_arn_suffix, { stat = "Average", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "ALB: Requests & Response Time"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 6
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/ApplicationELB", "HTTPCode_ELB_4XX_Count", "LoadBalancer", local.alb_arn_suffix, { stat = "Sum", period = 300 }],
            ["AWS/ApplicationELB", "HTTPCode_ELB_5XX_Count", "LoadBalancer", local.alb_arn_suffix, { stat = "Sum", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "ALB: 4XX & 5XX Error Codes"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 12
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Invocations", "FunctionName", var.lambda_function_name, { stat = "Sum", period = 300 }],
            ["AWS/Lambda", "Errors", "FunctionName", var.lambda_function_name, { stat = "Sum", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "Lambda: Invocations & Errors"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 12
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Duration", "FunctionName", var.lambda_function_name, { stat = "Average", period = 300 }],
            ["AWS/Lambda", "Duration", "FunctionName", var.lambda_function_name, { stat = "p90", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "Lambda: Duration (Avg & p90)"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 16
        y      = 12
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Errors", "FunctionName", var.lambda_function_name, { id = "e1", visible = false, stat = "Sum", period = 300 }],
            ["AWS/Lambda", "Invocations", "FunctionName", var.lambda_function_name, { id = "e2", visible = false, stat = "Sum", period = 300 }],
            [{ expression = "e1 / e2 * 100", label = "Error Rate (%)", id = "e3" }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "Lambda: Error Rate (%)"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 18
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/RDS", "DatabaseConnections", "DBInstanceIdentifier", var.rds_instance_id, { stat = "Average", period = 300 }],
            ["AWS/RDS", "CPUUtilization", "DBInstanceIdentifier", var.rds_instance_id, { stat = "Average", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "RDS: DB Connections & CPU Utilization"
          period  = 300
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 18
        width  = 8
        height = 6
        properties = {
          metrics = [
            ["AWS/RDS", "ReadLatency", "DBInstanceIdentifier", var.rds_instance_id, { stat = "Average", period = 300 }],
            ["AWS/RDS", "WriteLatency", "DBInstanceIdentifier", var.rds_instance_id, { stat = "Average", period = 300 }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "RDS: Read & Write Latency"
          period  = 300
        }
      },
      {
        type   = "alarm"
        x      = 0
        y      = 24
        width  = 8
        height = 6
        properties = {
          title  = "CloudWatch Lab: Alarms Status"
          alarms = var.alarm_arns
        }
      },
      {
        type   = "text"
        x      = 8
        y      = 24
        width  = 8
        height = 6
        properties = {
          markdown = "## CloudWatch Observability Dashboard\n\n**Purpose:** Centralized monitoring for practice environment resources.\n\n**Region:** `${var.aws_region}`\n\n**Monitored Services:**\n- **EC2:** Instance CPU, Memory & Disk (CWAgent), Network I/O\n- **ALB:** Request Counts, Target Response Times, 4XX & 5XX Errors\n- **Lambda:** Invocations, Errors, Average & p90 Durations, Error Rate (%)\n- **RDS:** Database Connections, CPU, Read & Write Latencies"
        }
      }
    ]
  })
}
