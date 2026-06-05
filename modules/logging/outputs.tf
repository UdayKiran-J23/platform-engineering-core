output "bucket_name" {
  value = aws_s3_bucket.central_logs.bucket
}

output "bucket_arn" {
  value = aws_s3_bucket.central_logs.arn
}

output "log_group_names" {
  value = { for env, lg in aws_cloudwatch_log_group.env_log_group : env => lg.name }
}
