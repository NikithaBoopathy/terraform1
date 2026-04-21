provider "aws" {
  region =var.aws_region
}

module "my-vpc" {
  source = "./modules/vpc"

#  vpc_cidr            = var.vpc_cidr
 # public_subnet_cidr  = var.public_subnet_cidr
  # private_subnet_cidr = var.private_subnet_cidr

  # Pass variables into the module
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  availability_zone   = "${var.aws_region}a"
  
  # Replace this with a valid AMI ID for your region (this is an Amazon Linux 2 AMI for us-east-1)
  ami_id              = "ami-0c101f26f147fa7fd" 
  instance_type       = "t2.micro"
}