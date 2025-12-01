output "cloudfront_url" {
  value       = "https://${aws_cloudfront_distribution.s3_distribution.domain_name}"
  description = "CloudFront distribution URL"
}

output "s3_bucket_name" {
  value       = aws_s3_bucket.video_bucket.id
  description = "S3 bucket name for content storage"
}