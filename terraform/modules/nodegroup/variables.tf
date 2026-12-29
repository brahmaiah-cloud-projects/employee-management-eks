variable "cluster_name" {

  description = "EKS Cluster Name"

  type = string

}

variable "private_subnet_ids" {

  description = "Private Subnet ids"

  type = list(string)

}

variable "desired_size" {

  description = "Desired Number Of Nodes"


  type = number

}

variable "min_size" {

  description = "Min Nodes"

  type = number

}

variable "max_size" {

  description = "Max Nodes"

  type = number

}
