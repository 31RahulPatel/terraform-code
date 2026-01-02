module "vpc" {
  source                 = "./modules/vpc"
  project_name           = "terra-day2"
  vpc_cidr               = var.vpc_cidr
  public_subnet_cidr     = var.public_subnet_cidr
  private_subnet_cidr_1  = var.private_subnet_cidr_1
  private_subnet_cidr_2  = var.private_subnet_cidr_2
  availability_zone      = var.availability_zone
  availability_zone_2    = var.availability_zone_2
}

# Public EC2 Instance
module "public_instance" {
  source              = "./modules/ec2"
  instance_name       = "public-web-server"
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_id           = module.vpc.public_subnet_id
  sg_id               = module.vpc.public_security_group_id
  key_name            = var.key_name
  associate_public_ip = true
  user_data = base64encode(templatefile("${path.module}/user_data/web_server.sh", {}))
}

# Private EC2 Instance
module "private_instance" {
  source              = "./modules/ec2"
  instance_name       = "private-app-server"
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_id           = module.vpc.private_subnet_1_id
  sg_id               = module.vpc.private_security_group_id
  key_name            = var.key_name
  associate_public_ip = false
  user_data = base64encode(templatefile("${path.module}/user_data/app_server.sh", {}))
}