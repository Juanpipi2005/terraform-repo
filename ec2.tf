resource "aws_instance" "mysql_server" {
  ami                    = "ami-0c101f26f147fa7fd"
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.main_sg.id]

  user_data = file("user_data.sh")

  tags = {
    Name = "mysql-server"
  }
}