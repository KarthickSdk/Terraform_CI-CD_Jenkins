resource "aws_instance" "EC2_2" {
  ami           = "ami-0532be01f26a3de55"
  instance_type = "t3.micro"

  tags = {
    Name = "EC2_2_${keys(local.db_secret)[0]}"
  }
}

locals {
  db_secret = jsondecode(data.aws_secretsmanager_secret_version.db_credentials.secret_string)
}

