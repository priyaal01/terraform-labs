resource "aws_key_pair" "deployer_key" {
    key_name = var.ec2_key_name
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
    for_each = tomap({
        single-terra-instance-1 = "t3.micro"
        single-terra-instance-2 = "t3.micro"
        single-terra-instance-4 = "t3.large"

    }

    )
    key_name = aws_key_pair.deployer_key.key_name
    security_groups = [ aws_security_group.my_security_group.name ]
    instance_type = each.value
    ami = var.ec2_ami_id
    user_data = file("scripts.sh")

    root_block_device {
      volume_size = var.env == "prod" ? 20 : var.ec2_default_volume_size
      volume_type = var.ec2_volume_type
    }

    tags = {
        Name = each.key
        Environment = var.env
    }
}

resource "aws_instance" "ec2-instance"{
    ami = var.ec2_ami_id_two
    instance_type = var.ec2_instance_type

    tags = {
      Name = "terra-instance"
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
  