resource "aws_instance" "terraform" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = var.environment == "dev"? "t3.micro":"t3.small"
    vpc_security_group_ids = [aws_security_group.allow-all.id]
    tags = {
        Name = "terraform"
        Terraform = "true"
    }
} 

resource "aws_security_group" "allow-all" {
    name   = "allow-all"
  # ... other configuration ...

    egress {
        from_port        = 0 #fromport 0 to to port 0 means allow all ports
        to_port          = 0
        protocol         = "-1" # - means all protocols
        cidr_blocks      = ["0.0.0.0/0"]
    }

    ingress {
        from_port        = 0 #fromport 0 to to port 0 means allow all ports
        to_port          = 0
        protocol         = "-1" # - means all protocols
        cidr_blocks      = ["0.0.0.0/0"]
    }

    tags = {
        Name = "allow-all"
    }
}