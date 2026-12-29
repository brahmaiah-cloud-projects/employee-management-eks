resource "aws_iam_role" "nodegroup_role" {

  name = "eks-nodegroup-role"

  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Effect = "Allow"

        Principal = {

          Service = "ec2.amazonaws.com"

        }

        Action = "sts:AssumeRole"

      }

    ]

  })

}

resource "aws_iam_role_policy_attachment" "nodegroup_policy" {

  role = aws_iam_role.nodegroup_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"

}

resource "aws_iam_role_policy_attachment" "ecr_readonly_policy" {

  role = aws_iam_role.nodegroup_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"

}

resource "aws_iam_role_policy_attachment" "cni_policy" {

  role = aws_iam_role.nodegroup_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"

}

resource "aws_eks_node_group" "node_group" {

  cluster_name = var.cluster_name

  node_group_name = "three-tier-node-group"

  node_role_arn = aws_iam_role.nodegroup_role.arn

  subnet_ids = var.private_subnet_ids

  scaling_config {

    desired_size = var.desired_size

    min_size = var.min_size

    max_size = var.max_size

  }

  instance_types = ["t3.small"]

  depends_on = [

    aws_iam_role_policy_attachment.nodegroup_policy,

    aws_iam_role_policy_attachment.ecr_readonly_policy,

    aws_iam_role_policy_attachment.cni_policy

  ]

}
