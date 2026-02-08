module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr            = local.vpc_cidr
  public_subnet_cidrs = local.public_subnet_cidrs
}

module "compute" {
  source            = "./modules/compute"
  vpc_id            = module.vpc.vpc_id
  instance_image    = var.instance_image
  instance_type     = var.instance_type
  public_subnet_ids = module.vpc.public_subnet_ids
}
