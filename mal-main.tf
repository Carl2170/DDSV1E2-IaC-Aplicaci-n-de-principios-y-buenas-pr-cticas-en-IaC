provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "webserver1" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = {
    Name = "Web1"
  }
  key_name = "my-key"
  user_data = <<EOF
#!/bin/bash
echo "db_password=supersecret123" >> /etc/environment
EOF
}

resource "aws_instance" "webserver2" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = {
    Name = "Web2"
  }
  key_name = "my-key"
  user_data = <<EOF
#!/bin/bash
echo "db_password=supersecret123" >> /etc/environment
EOF
}