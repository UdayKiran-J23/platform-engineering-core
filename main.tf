module "logging" {
  source      = "./modules/logging"
  bucket_name = "${var.project_name}-central-logs-${random_id.suffix.hex}"
  environments = ["dev", "staging", "prod"]
}

resource "random_id" "suffix" {
  byte_length = 4
}

module "vpc_dev" {
  source              = "./modules/vpc"
  env                 = "dev"
  cidr_block          = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  region              = var.region
}

module "vpc_staging" {
  source              = "./modules/vpc"
  env                 = "staging"
  cidr_block          = "10.1.0.0/16"
  public_subnet_cidr  = "10.1.1.0/24"
  private_subnet_cidr = "10.1.2.0/24"
  region              = var.region
}

module "vpc_prod" {
  source              = "./modules/vpc"
  env                 = "prod"
  cidr_block          = "10.2.0.0/16"
  public_subnet_cidr  = "10.2.1.0/24"
  private_subnet_cidr = "10.2.2.0/24"
  region              = var.region
}

module "iam_dev" {
  source          = "./modules/iam"
  env             = "dev"
  log_bucket_name = module.logging.bucket_name
}

module "iam_staging" {
  source          = "./modules/iam"
  env             = "staging"
  log_bucket_name = module.logging.bucket_name
}

module "iam_prod" {
  source          = "./modules/iam"
  env             = "prod"
  log_bucket_name = module.logging.bucket_name
}
