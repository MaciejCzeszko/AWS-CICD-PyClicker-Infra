resource "aws_db_subnet_group" "pyclicker-db-subnet-group" {
  description = "RDS subnet group"
  subnet_ids  = [aws_subnet.public_a.id, aws_subnet.public_b.id]
}

resource "aws_db_instance" "RDS-instance" {
  engine                  = "postgres"
  engine_version          = "16"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp2"
  db_name                 = "pyclicker"
  username                = var.db_username
  password                = var.db_password
  port                    = 5432
  vpc_security_group_ids  = [aws_security_group.pyclicker-rds-sg.id]
  db_subnet_group_name    = aws_db_subnet_group.pyclicker-db-subnet-group.name
  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 0
  skip_final_snapshot     = true
  deletion_protection     = false
  storage_encrypted       = true
}