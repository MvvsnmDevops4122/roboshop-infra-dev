
# Create CloudFront Distribution
resource "aws_cloudfront_distribution" "alb" {
  enabled = true
  comment = "CloudFront distribution for ALB"

  # Origin Configuration - Frontend ALB
  origin {
    domain_name = "${var.project}-${var.environment}.${var.domain_name}"
    origin_id   = "${var.project}-${var.environment}.${var.domain_name}"

    # Configure communication between CloudFront and ALB
    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only" # Use "http-only" if ALB has no SSL cert
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  # Ordered Cache Behavior 0 - Cache Images
  ordered_cache_behavior {
    path_pattern     = "/images/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"] #Specifies which HTTP request methods CloudFront accepts and processes.
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "${var.project}-${var.environment}.${var.domain_name}" #Specifies which HTTP request methods CloudFront can cache.

    #GET: Retrieves content, such as an image.
    #GET: CloudFront can cache the requested content.

    # Cache duration in seconds
    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400

    # Enable automatic content compression
    compress = true

    # Redirect HTTP requests to HTTPS
    viewer_protocol_policy = "redirect-to-https"

    # Use AWS managed CachingOptimized policy
    cache_policy_id = data.aws_cloudfront_cache_policy.caching_optimised.id
  }

  # Ordered Cache Behavior 1 - Cache Videos
  ordered_cache_behavior {
    path_pattern     = "/videos/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "${var.project}-${var.environment}.${var.domain_name}"

    # Cache duration in seconds
    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400

    # Enable automatic content compression
    compress = true

    # Redirect HTTP requests to HTTPS
    viewer_protocol_policy = "redirect-to-https"

    # Use AWS managed CachingOptimized policy
    cache_policy_id = data.aws_cloudfront_cache_policy.caching_optimised.id
  }

  # Default Cache Behavior - All other requests
  default_cache_behavior {
    target_origin_id       = "${var.project}-${var.environment}.${var.domain_name}"
    viewer_protocol_policy = "redirect-to-https"

    # Allow all supported HTTP methods for application and API requests
    allowed_methods = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cached_methods  = ["GET", "HEAD", "OPTIONS"]

    # Enable automatic content compression
    compress = true

    # Disable caching for dynamic application and API requests
    cache_policy_id = data.aws_cloudfront_cache_policy.caching_disabled.id
  }

  # Geographic Restrictions
  restrictions {
    geo_restriction {
      # Allow access only from the specified countries
      restriction_type = "whitelist"

      # United States, India, United Kingdom and Germany
      locations = ["US", "IN", "GB", "DE"]
    }
  }

  # SSL/TLS Certificate Configuration
  viewer_certificate {
    # Retrieve ACM certificate ARN from SSM Parameter Store
    acm_certificate_arn = data.aws_ssm_parameter.certificate_arn.value

    # Enable HTTPS using SNI
    ssl_support_method = "sni-only"

    # Configure minimum supported TLS version
    minimum_protocol_version = "TLSv1.2_2021"
  }
}

# Create Route 53 DNS Record for CloudFront
resource "aws_route53_record" "cdn" {
  zone_id = var.zone_id

  # Custom CDN domain name
  name = "${var.project}-cdn.${var.domain_name}"
  type = "A"

  # Point the custom domain to CloudFront Distribution
  alias {
    name                   = aws_cloudfront_distribution.alb.domain_name
    zone_id                = aws_cloudfront_distribution.alb.hosted_zone_id
    evaluate_target_health = true
  }

  # Allow overwriting an existing DNS record
  allow_overwrite = true
}