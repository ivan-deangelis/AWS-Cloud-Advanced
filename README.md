# Streamify - Video Streaming Infrastructure

AWS infrastructure for the Streamify video streaming platform, managed with Terraform.

## 🏗️ Architecture

This project provisions:
- **S3 Bucket** - Storage for video content and static files
- **CloudFront Distribution** - Global CDN for content delivery
- **Origin Access Control (OAC)** - Secure S3 access from CloudFront
- **Bucket Policies** - Proper security configurations

## 📋 Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) configured with valid credentials
- AWS Account with appropriate permissions

## 📁 Project Structure

```
.
├── main.tf                    # Main infrastructure configuration
├── variables.tf               # Variable definitions
├── outputs.tf                 # Output definitions
├── files/                     # Static files to upload
│   ├── index.html            # Landing page
│   └── video.mp4             # Video content
├── .gitignore                # Git exclusions
├── .terraform/               # Terraform cache (gitignored)
├── .terraform.lock.hcl       # Provider version lock
└── README.md                 # This file
```

## 🚀 Getting Started

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Preview Changes

```bash
terraform plan
```

### 3. Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm.

### 6. Access Your Site

After deployment, Terraform will output your CloudFront URL:

```
Outputs:
cloudfront_url = "https://<YOUR_DISTRIBUTION_ID>.cloudfront.net"
s3_bucket_name = "your-bucket-name"
```

Visit the CloudFront URL to see your deployed site!

## 🔧 Configuration

### Variables

All configurable values are defined in `variables.tf`:

| Variable | Description | Default |
|----------|-------------|---------|
| `aws_region` | AWS region for resources | `us-east-1` |
| `environment` | Environment name | `dev` |
| `project_name` | Project identifier | `streamify` |
| `s3_bucket_name` | S3 bucket name | **Required** |
| `s3_force_destroy` | Allow bucket deletion with objects | `false` |
| `cloudfront_price_class` | CloudFront pricing tier | `PriceClass_100` |
| `cache_default_ttl` | Default cache TTL (seconds) | `3600` |
| `files_directory` | Source directory for uploads | `files` |

### Outputs

After deployment, the following outputs are available:

- `cloudfront_url` - Full HTTPS URL to your CloudFront distribution
- `s3_bucket_name` - Name of the created S3 bucket

## 🔄 Updating Content

When you modify files in the `files/` directory:

1. Run `terraform apply`
2. Terraform detects changes via MD5 hash
3. Only changed files are uploaded
4. CloudFront may cache old content for up to 24 hours

### Invalidate CloudFront Cache

To force CloudFront to fetch updated content immediately:

```bash
aws cloudfront create-invalidation \
  --distribution-id <YOUR_DISTRIBUTION_ID> \
  --paths "/*"
```

Get your distribution ID from:
```bash
terraform output cloudfront_url
# Or check the AWS Console
```

## 🗑️ Cleanup

To destroy all resources:

```bash
terraform destroy
```

⚠️ **Warning:** This will delete your S3 bucket and all content if `s3_force_destroy = true`.

## 🔐 Security Notes

- S3 bucket is private and only accessible via CloudFront OAC
- All viewer traffic is redirected to HTTPS
- Resources are tagged automatically for tracking
