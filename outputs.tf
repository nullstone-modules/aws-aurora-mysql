output "region" {
  value       = data.aws_region.this.name
  description = "string ||| The AWS Region that this cluster is deployed"
}

output "db_instance_arn" {
  value       = aws_rds_cluster.this.arn
  description = "string ||| ARN of the MySQL instance"
}

output "db_instance_id" {
  value       = aws_rds_cluster.this.id
  description = "string ||| ID of the MySQL instance"
}

output "db_master_secret_name" {
  value       = aws_secretsmanager_secret.password.name
  description = "string ||| The name of the secret in AWS Secrets Manager containing the password"
}

output "db_hostname" {
  value       = aws_rds_cluster.this.endpoint
  description = "string ||| The hostname of the mysql instance."
}

output "db_port" {
  value       = aws_rds_cluster.this.port
  description = "number ||| The port of the mysql instance."
}

output "db_endpoint" {
  value       = "${aws_rds_cluster.this.endpoint}:${local.port}"
  description = "string ||| The endpoint URL to access the MySQL instance."
}

output "db_security_group_id" {
  value       = aws_security_group.this.id
  description = "string ||| The ID of the security group attached to the mysql instance."
}

output "db_admin_function_name" {
  value       = module.db_admin.function_name
  description = "string ||| AWS Lambda Function name for database admin utility"
}

output "db_log_groups" {
  value       = { for log_type, group in aws_cloudwatch_log_group.this : log_type => group.name }
  description = "map(string) ||| The names of the CloudWatch Log Groups (keyed by log type) where mysql logs are emitted for the cluster."
}

output "metrics_provider" {
  value       = "cloudwatch"
  description = "string ||| "
}

output "metrics_reader" {
  value = {
    role_arn         = aws_iam_role.log_reader.arn
    session_duration = 3600
  }
  description = "object({ role_arn: string, session_duration: number }) ||| An IAM role with explicit privilege to read logs and metrics from Cloudwatch. Assumable by the Nullstone agent."
}

output "metrics_mappings" {
  value = local.metrics_mappings
}
