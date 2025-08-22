resource "aws_db_instance" "mydb" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = var.db_instance
  db_name              = bharathi
  username             = Dbserver
  password             = fix-all-server
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true
  publicly_accessible  = true

  tags = {
    Name = "jenkins-rds-db"
  }
}

