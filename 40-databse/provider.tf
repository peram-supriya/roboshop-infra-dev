terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 6.0"
        }
    }

    backend "s3" {
        bucket = "roboshop-state-aws-dev"  #replace with your unique bucket name
        key = "roboshop-database-dev"
        region = "us-east-1"
        encrypt = true 
        use_lockfile = true       
    }
}

provider "aws" {
    region = "us-east-1"
}
