variable "vpc_cidr" {

  description = "VPC CIDR Block"

  type = string

}

variable "public_subnet_1_cidr" {

  description = "CIDR For Public Subnet -1"

  type = string

}

variable "public_subnet_2_cidr" {

  description = "CIDR for Public Subnet -2"

  type = string

}

variable "private_subnet_1_cidr" {

  description = "CIDR for Private Subnet -1"

  type = string

}

variable "private_subnet_2_cidr" {

  description = "CIDR for Private Subnet -2"

  type = string

}

variable "private_db_subnet_1_cidr" {

  description = "CIDR For DB"

  type = string

}

variable "private_db_subnet_2_cidr" {

  description = "CIDR for DB -2"

  type = string

}

