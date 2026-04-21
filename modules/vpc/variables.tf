variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "ami_id" {
  description="AMI ID for EC2 instance"
  type= string
}

variable "instance_type" {
  description = "EC2 instance type"
  type= string
  default= "t2.micro"
}

