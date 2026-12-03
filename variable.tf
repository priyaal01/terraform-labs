variable "ec2_instance_type" {
  type        = string
  default     = "t3.micro" 
}

variable "ec2_ami_id" {
  type        = string
  default     = "ami-0cd977c8141478382" 
}

variable "ec2_ami_id_two" {
  type = string
  default = "ami-0fc046003f946a104"
}


variable "ec2_key_name" {
  type        = string
  default     = "terra-key-ec2" 
}

variable "ec2_default_volume_size" {
  type        = number
  default     = 10 
}

variable "ec2_volume_type" {
  type        = string
  default     = "gp3" 
}


variable "env" {
  default = "prod"
  type = string
}
