# --------------------------------------------------------
# Create ACM Certificate
# --------------------------------------------------------

# Request an SSL/TLS certificate from AWS Certificate Manager (ACM)
# for the main domain and its first-level subdomains.

resource "aws_acm_certificate" "roboshop" {
  domain_name       = var.domain_name
  validation_method = "DNS"

  # Add wildcard domain to cover first-level subdomains
  subject_alternative_names = ["*.${var.domain_name}"]

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}"
    }
  )

  # Create a new certificate before destroying the existing one
  lifecycle {
    create_before_destroy = true
  }
}

# --------------------------------------------------------
# Create Route 53 DNS Validation Records
# --------------------------------------------------------
resource "aws_route53_record" "roboshop" {
  # Create DNS records for all certificate validation domains
  for_each = {
    for dvo in aws_acm_certificate.roboshop.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = var.zone_id
}

# --------------------------------------------------------
# Validate ACM Certificate
# --------------------------------------------------------
resource "aws_acm_certificate_validation" "roboshop" {
  certificate_arn = aws_acm_certificate.roboshop.arn

  # Wait until DNS validation records are verified
  validation_record_fqdns = [
    for record in aws_route53_record.roboshop : record.fqdn
  ]
}