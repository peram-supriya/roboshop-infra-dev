resource "aws_instance" "bastin" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.public_subnet_ids
    vpc_security_group_ids = [local.bastion_sg_id]
    iam_instance_profile = aws_iam_instance_profile.bastin.name
    user_data = file("bastion.sh")
    root_block_device {
        volume_size = 50
        volume_type = "gp3"
        # EBS volume tags
        tags = merge(
          {
              Name = "${var.project}-${var.environment}-bastin"
          },
          local.comman_tags
    )
    }

    tags = merge(
        {
            Name = "${var.project}-${var.environment}-bastin"
        },
        local.comman_tags
    )
  
}

resource "aws_iam_role" "bastin" {
  name = "RoboshopDevBastin"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags =  merge(
        {
            Name = "RoboshopDevBastin"
        },
        local.comman_tags
    )
}

resource "aws_iam_role_policy_attachment" "bastin" {
  role       = aws_iam_role.bastin.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

#create the instance profile

resource "aws_iam_instance_profile" "bastin" {
  name = "${var.project}-${var.environment}-bastin"
  role = aws_iam_role.bastin.name
}