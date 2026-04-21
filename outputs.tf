# Extracting outputs from the module to display in the CLI
output "infrastructure_vpc_id" {
  description = "The ID of the VPC created by the module"
  value       = module.my-vpc.vpc_id
}

output "public_ec2_public_ip" {
  description = "Public IP of the EC2 instance in the public subnet"
  value       = module.my-vpc.public_instance_ip
}

output "private_ec2_private_ip" {
  description = "Private IP of the EC2 instance in the private subnet"
  value       = module.my-vpc.private_instance_ip
}