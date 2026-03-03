resource "aws_instance" "terraform" {
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.allow-all.id]
    tags = var.ec2_tags
} 

resource "aws_security_group" "allow-all" {
    name   = var.sg_name
  # ... other configuration ...

    egress {
        from_port        = var.egress_from_port #fromport 0 to to port 0 means allow all ports
        to_port          = var.egress_to_port
        protocol         = var.protocol # - means all protocols
        cidr_blocks      = var.cidr
    }

    ingress {
        from_port        = var.ingress_from_port #fromport 0 to to port 0 means allow all ports
        to_port          = var.ingress_to_port
        protocol         = var.protocol # - means all protocols
        cidr_blocks      = var.cidr
    }

    tags = {
        Name = "allow-all"
    }
}