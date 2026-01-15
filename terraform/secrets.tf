resource "aws_secretsmanager_secret" "mongo" {
  name = "${var.app_name}/mongo"
}

resource "aws_secretsmanager_secret_version" "mongo" {
  secret_id     = aws_secretsmanager_secret.mongo.id
  secret_string = var.mongo_uri
}
