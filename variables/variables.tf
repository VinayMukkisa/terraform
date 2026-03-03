variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
}


variable "instance_type" {
    default ="t3.micro"
}


variable "ec2_tags" {
    default = {
        Name ="terraform-demo"
        erraform = "true"
        Project = "joindevops"
        Environment = "dev"
    }
  
}

variable "sg_name" {
    default ="allow-all"
    # optional to inform what is this variable about
    description = "Security Group Name to attach to EC2 instance"  
}



variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "ingress_from_port" {
    default = 0
}

variable "ingress_to_port" {
    default = 0
}

variable "egress_from_port" {
    default = 0
}

variable "egress_to_port" {
    default = 0
}

variable "protocol" {
    type = string
    default = "-1"
}
