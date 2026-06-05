output "dev_vpc_id" {
  value = module.vpc_dev.vpc_id
}

output "staging_vpc_id" {
  value = module.vpc_staging.vpc_id
}

output "prod_vpc_id" {
  value = module.vpc_prod.vpc_id
}

output "central_log_bucket" {
  value = module.logging.bucket_name
}

output "log_groups" {
  value = module.logging.log_group_names
}
