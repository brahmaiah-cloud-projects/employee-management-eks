output "vpc_id" {

  value = module.vpc.vpc_id

}

output "public_subnet_1_id" {

  value = module.vpc.public_subnet_1_id

}

output "public_subnet_2_id" {

  value = module.vpc.public_subnet_2_id

}

output "private_subnet_ids" {

  value = module.vpc.private_subnet_ids

}

output "private_db_subnet_ids" {

  value = module.vpc.private_db_subnet_ids

}

output "cluster_name" {

  value = module.eks.cluster_name

}

output "cluster_arn" {

  value = module.eks.cluster_arn

}
