variable "bucket_name" {
  description = "Name of the centralized S3 logging bucket"
  type        = string
}

variable "environments" {
  description = "List of environments to create log groups for"
  type        = list(string)
  default     = ["dev", "staging", "prod"]
}
