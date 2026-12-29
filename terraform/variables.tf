variable "aws_region" {

  description = "AWS Region"

  type = string

}

variable "vpc_cidr" {

  description = "CIDR for VPC"

  type = string

}

variable "public_subnet_1_cidr" {

  description = "CIDR For Public Dubnet -1"

  type = string

}

variable "public_subnet_2_cidr" {

  description = "CIDR for Public Subnet -2"

  type = string

}

variable "private_subnet_1_cidr" {

  description = "CIDR For Private Subnet -1"

  type = string

}

variable "private_subnet_2_cidr" {

  description = "CIDR for Private Subnet-2"

  type = string
}

variable "private_db_subnet_1_cidr" {

  description = "CIDR For Private DB-1"

  type = string

}

variable "private_db_subnet_2_cidr" {

  description = "CIDR For DB Subnet -2"

  type = string

}

variable "cluster_name" {

  description = "EKS Cluster Name"

  type = string

}

variable "desired_size" {

  description = " Desired Number Of Pods"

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
