resource "aws_instance" "mongodb" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.database_subnet_ids
    vpc_security_group_ids = [local.mongodb_sg_id]
    #iam_instance_profile = aws_iam_instance_profile.bastin.name

    tags = merge(
        {
            Name = "${var.project}-${var.environment}-mongodb"
        },
        local.comman_tags
    )
  
}

resource "terraform_data" "bootstrap" {
  triggers_replace = [
    aws_instance.mongodb.id
    
  ]

  connection {
    type        = "ssh"
    user        = "ec2_user"
    password    = "DevOps321"
    host        = aws_instance.mongodb.private_ip  # Note: Use 'self' to avoid circular dependencies
  }

provisioner "file" {
    source     = "bootstrap.sh"   # local file path
    destination = "/tmp/bootstrap.sh"  #destination path on the remote machine(server)
  }



  provisioner "remote-exec" {
    inline = [ 
        "chmod +x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh"
     ]
  }
}