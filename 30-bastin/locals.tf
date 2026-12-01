locals {
    ami_id = data.aws_ami.joindevops.id
    #public subnet 1a availability zone
    public_subnet_ids = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]
    bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value

    comman_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"

    }
}