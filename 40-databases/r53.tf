
# MongoDB Route 53 Record
resource "aws_route53_record" "mongodb" {
  zone_id         = var.zone_id
  name            = "mongodb-${var.environment}.${var.domain_name}"
  type            = "A"
  ttl             = 300
  records         = [aws_instance.mongodb_instance.private_ip]
  allow_overwrite = true
}

# Redis Route 53 Record
resource "aws_route53_record" "redis" {
  zone_id         = var.zone_id
  name            = "redis-${var.environment}.${var.domain_name}"
  type            = "A"
  ttl             = 300
  records         = [aws_instance.redis_instance.private_ip]
  allow_overwrite = true
}

# MySQL Route 53 Record
resource "aws_route53_record" "mysql" {
  zone_id         = var.zone_id
  name            = "mysql-${var.environment}.${var.domain_name}"
  type            = "A"
  ttl             = 300
  records         = [aws_instance.mysql_instance.private_ip]
  allow_overwrite = true
}

# RabbitMQ Route 53 Record
resource "aws_route53_record" "rabbitmq" {
  zone_id         = var.zone_id
  name            = "rabbitmq-${var.environment}.${var.domain_name}"
  type            = "A"
  ttl             = 300
  records         = [aws_instance.rabbitmq_instance.private_ip]
  allow_overwrite = true
}

