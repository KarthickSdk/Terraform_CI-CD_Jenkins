data "aws_instance" "test_1"{
    filter {
        name   = "tag:Name"
        values = ["EC2_1"]
    }
}

data "aws_secretsmanager_secret" "secret"{
    name = "mydbtestsecret"
}

data "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = data.aws_secretsmanager_secret.secret.id
}