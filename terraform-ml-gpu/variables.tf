variable "aws_region" {
  default = "us-east-2"
}

variable "instance_type" {
  default = "c6i.8xlarge"
}


variable "key_name" {
  description = "Existing EC2 key pair name"
}

variable "allowed_ip" {
  description = "Your public IP for SSH access (x.x.x.x/32)"
}



variable "ec2_state" {
  description = "The state of the instance: running or stopped"
  type        = string
  default     = "running" 
}