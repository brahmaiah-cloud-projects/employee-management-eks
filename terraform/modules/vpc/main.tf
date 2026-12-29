resource "aws_vpc" "eks_vpc" {

  cidr_block = var.vpc_cidr

  enable_dns_hostnames = true

  enable_dns_support = true

  tags = {

    Name = "Eks-Vpc"

  }

}


resource "aws_subnet" "public_1" {

  cidr_block = var.public_subnet_1_cidr

  vpc_id = aws_vpc.eks_vpc.id

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = true

  tags = {

    Name = "Public-Subnet-1"


  }

}

resource "aws_subnet" "public_2" {

  vpc_id = aws_vpc.eks_vpc.id

  cidr_block = var.public_subnet_2_cidr

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = true

  tags = {

    Name = "Public-Subnet-2"

  }

}


resource "aws_subnet" "private_1" {

  vpc_id = aws_vpc.eks_vpc.id

  cidr_block = var.private_subnet_1_cidr

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = false

  tags = {

    Name = "Private-Subnet-1"

  }

}

resource "aws_subnet" "private_2" {

  vpc_id = aws_vpc.eks_vpc.id

  cidr_block = var.private_subnet_2_cidr

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = false

  tags = {

    Name = "Private-Subnet-2"

  }

}


resource "aws_subnet" "private_db_subnet_1" {

  vpc_id = aws_vpc.eks_vpc.id

  cidr_block = var.private_db_subnet_1_cidr

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = false

  tags = {

    Name = "Private-Subnet-DB-1"


  }

}

resource "aws_subnet" "private_db_subnet_2" {

  vpc_id = aws_vpc.eks_vpc.id

  cidr_block = var.private_db_subnet_2_cidr

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = false

  tags = {

    Name = "Private-Subnet-DB-2"


  }

}

resource "aws_internet_gateway" "eks_gateway" {

  vpc_id = aws_vpc.eks_vpc.id

  tags = {

    Name = "EKS-IGW"

  }
}

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.eks_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.eks_gateway.id

  }

  tags = {

    Name = "Public-Route-Table"

  }

}

resource "aws_route_table_association" "public_1" {

  route_table_id = aws_route_table.public.id

  subnet_id = aws_subnet.public_1.id

}

resource "aws_route_table_association" "public_2" {

  route_table_id = aws_route_table.public.id

  subnet_id = aws_subnet.public_2.id

}

resource "aws_eip" "nat_eip" {

  domain = "vpc"

  tags = {

    Name = "NAT-EIP"

  }

}

resource "aws_nat_gateway" "nat_gateway" {

  allocation_id = aws_eip.nat_eip.id

  subnet_id = aws_subnet.public_1.id

  tags = {

    Name = "EKS-NAT-GATEWAY"

  }

  depends_on = [

    aws_internet_gateway.eks_gateway

  ]

}


resource "aws_route_table" "private" {

  vpc_id = aws_vpc.eks_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.nat_gateway.id

  }

  tags = {

    Name = "Private-Route-table"

  }

}


resource "aws_route_table_association" "private_1" {

  subnet_id = aws_subnet.private_1.id

  route_table_id = aws_route_table.private.id

}

resource "aws_route_table_association" "private" {

  subnet_id = aws_subnet.private_2.id

  route_table_id = aws_route_table.private.id

}

