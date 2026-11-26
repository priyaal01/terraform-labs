resource "aws_key_pair" "deployer_key" {
    key_name = "terra-key-ec2"
    public_key = file("terra-key-ec2.pub")
}

resource "aws_default_vpc" "default" {
  
}


resource "aws_security_group" "my_security_group" {
  name        = "allow_ssh_sg"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_default_vpc.default.id


    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "allow_ssh_sg"
    }

}


resource "aws_instance" "my_instance" {
    key_name = aws_key_pair.deployer_key.key_name
    security_groups = [ aws_security_group.my_security_group.name ]
    instance_type = "t3.micro"
    ami = "ami-02f853b31ccb5871f"

    root_block_device {
      volume_size = 8
      volume_type = "gp3"
    }

    tags = {
        Name = "single-terra-instance"
    }
}

# module "ec2_instance" {
#   source  = "terraform-aws-modules/ec2-instance/aws"

#   name = "single-terra-instance"

#   instance_type = "t3.micro"
#   key_name      = aws_key_pair.deployer_key.key_name
#   monitoring    = true
#   subnet_id     = 

#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }
  