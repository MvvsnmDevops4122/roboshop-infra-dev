# Retrieve AWS managed cache policy to disable caching
data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

# Retrieve AWS managed cache policy for optimized caching
data "aws_cloudfront_cache_policy" "caching_optimised" {
  name = "Managed-CachingOptimized"
}

# Retrieve ACM certificate ARN from SSM Parameter Store
data "aws_ssm_parameter" "certificate_arn" {
  name = "/${var.project}/${var.environment}/frontend_alb_certificate_arn"
}