output "instance_public_ip" {
  value = data.aws_instance.test_1.public_ip
}

output "my_secret" {
  value = data.aws_secretsmanager_secret_version.db_credentials.secret_string
  sensitive = true
}