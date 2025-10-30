resource "aws_instance" "this" {
  ami           = var.ami
  instance_type = var.instance_type
  
  tags = {
    Name = "webserver-${var.name_suffix}"
  }
  
  key_name = var.key_name
  
  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    db_password = var.db_password
  }))
}