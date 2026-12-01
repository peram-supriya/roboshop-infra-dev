variable "project" {
    default = "roboshop"
  
}

variable "environment" {
    default = "dev"
  
}

variable "sg_name" {
    default = [
        #database
        "mongodb", "redis", "mysql", "rabbitmq",
        #backend
        "catalogue", "user", "cart", "shhiping", "payment",
        #backend_alb
        "backend_alb",
        #frontend
        "frontend",
        #frontend_alb
        "frontend_alb",
        #bastion
        "bastion"
    ]
  
}