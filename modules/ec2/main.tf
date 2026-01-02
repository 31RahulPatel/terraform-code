resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name               = var.key_name

  associate_public_ip_address = var.associate_public_ip

  user_data_base64 = var.user_data

  tags = {
    Name = var.instance_name
  }
}