resource "aws_db_instance" "rds" {
  allocated_storage    = 10
  db_name              = "my_database"
  engine               = var.rds_engine
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  username             = var.db-username
  password             = var.db_password
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true

  db_subnet_group_name = aws_db_subnet_group.db_subnet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  

  tags = {
    name = local.name.rds_name
  }
}