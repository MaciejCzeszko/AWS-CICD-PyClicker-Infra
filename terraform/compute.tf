resource "aws_instance" "pyclicker-app" {
  ami                    = "ami-000d209a4fc9822c4"
  instance_type          = "t3.micro"
  key_name               = "pyclicker"
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.pyclicker-ec2-sg.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_ssm.name
  user_data = templatefile("userdata.sh.tpl", {
    db_endpoint = aws_db_instance.RDS-instance.address
    db_username = var.db_username
    db_password = var.db_password
    db_name     = aws_db_instance.RDS-instance.db_name
  })
  user_data_replace_on_change = true

  tags = {
    Name      = "pyclicker-app"
    ManagedBy = "Terraform"
  }
}