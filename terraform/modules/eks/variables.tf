variable "cluster_name" {

  description = "EKS Cluster Name"

  type = string

}

variable "private_subnet_ids" {

  description = "Private Subnets IDs"

  type = list(string)

}
