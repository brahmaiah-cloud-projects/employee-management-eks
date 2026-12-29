module "vpc" {

  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr

  public_subnet_1_cidr = var.public_subnet_1_cidr

  public_subnet_2_cidr = var.public_subnet_2_cidr

  private_subnet_1_cidr = var.private_subnet_1_cidr

  private_subnet_2_cidr = var.private_subnet_2_cidr

  private_db_subnet_1_cidr = var.private_db_subnet_1_cidr

  private_db_subnet_2_cidr = var.private_db_subnet_2_cidr

}


module "eks" {

  source = "./modules/eks"

  cluster_name = var.cluster_name

  private_subnet_ids = module.vpc.private_subnet_ids

}

module "nodegroup" {

  source = "./modules/nodegroup"

  cluster_name = module.eks.cluster_name

  private_subnet_ids = module.vpc.private_subnet_ids

  desired_size = var.desired_size

  min_size = var.min_size

  max_size = var.max_size


}
