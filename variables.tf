variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "streamify"
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for content storage"
  type        = string
  default     = "streamify-poc-content-2025"
}

variable "s3_force_destroy" {
  description = "Allow Terraform to destroy the S3 bucket even if it contains objects"
  type        = bool
  default     = true
}

variable "cloudfront_price_class" {
  description = "CloudFront distribution price class"
  type        = string
  default     = "PriceClass_100"
}

variable "cache_default_ttl" {
  description = "Default TTL for cached objects (in seconds)"
  type        = number
  default     = 3600
}

variable "cache_max_ttl" {
  description = "Maximum TTL for cached objects (in seconds)"
  type        = number
  default     = 86400
}

variable "cache_min_ttl" {
  description = "Minimum TTL for cached objects (in seconds)"
  type        = number
  default     = 0
}

variable "default_root_object" {
  description = "Default root object for CloudFront distribution"
  type        = string
  default     = "index.html"
}

variable "files_directory" {
  description = "Directory containing files to upload"
  type        = string
  default     = "files"
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
