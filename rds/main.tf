resource "aws_db_subnet_group" "rds_sg" {
  name       = "${var.project}-db-subnet"
  subnet_ids = var.private_subnet_ids
}

resource "aws_db_instance" "db" {
  identifier = "${var.project}-db"
  allocated_storage = 20
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  username               = var.db_username
  password               = var.db_password
  db_subnet_group_name = aws_db_subnet_group.rds_sg.name
  skip_final_snapshot = true
  publicly_accessible = false
  vpc_security_group_ids = []

  tags = { Name = "${var.project}-db" }
}
