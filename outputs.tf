output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_instance_ip" {
  description = "Public IP of the public instance"
  value       = module.public_instance.public_ip
}

output "private_instance_ip" {
  description = "Private IP of the private instance"
  value       = module.private_instance.private_ip
}

output "public_instance_id" {
  description = "ID of the public instance"
  value       = module.public_instance.instance_id
}

output "private_instance_id" {
  description = "ID of the private instance"
  value       = module.private_instance.instance_id
}