locals {
    ami_id = data.aws_ami.joindevops.id
    #public subnet 1a availability zone
    database_subnet_ids = split(",", data.aws_ssm_parameter.database_subnet_ids.value)[0]
    mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value

    comman_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"

    }
}