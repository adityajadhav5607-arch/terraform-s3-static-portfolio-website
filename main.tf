terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  required_version = ">= 1.3"
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "resume_site" {
  bucket = "aditya-resume-site-12345" 
}

resource "aws_s3_bucket_public_access_block" "resume_site_block" {
  bucket                  = aws_s3_bucket.resume_site.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "resume_site" {
  bucket = aws_s3_bucket.resume_site.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

resource "aws_s3_bucket_policy" "public_policy" {
  bucket = aws_s3_bucket.resume_site.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.resume_site.arn}/*"
      }
    ]
  })
}

resource "aws_s3_object" "resume_html" {
  bucket       = aws_s3_bucket.resume_site.id
  key          = "index.html"
  source       = "C:/Users/adity/OneDrive/Desktop/terraform s3/resume_site.html"  # ensures correct file path
  content_type = "text/html"
}

resource "aws_s3_object" "resume_pdf" {
  bucket       = aws_s3_bucket.resume_site.id
  key          = "resume.pdf"
  source       = "C:/Users/adity/OneDrive/Desktop/terraform s3/resume.pdf"
  content_type = "application/pdf"
}

resource "aws_s3_object" "profile_pic" {
  bucket       = aws_s3_bucket.resume_site.id
  key          = "IMG_4456.jpg"
  source       = "C:/Users/adity/OneDrive/Desktop/terraform s3/IMG_4456.jpg"
  content_type = "image/jpeg"
}

resource "aws_cloudfront_origin_access_identity" "resume_identity" {
  comment = "Access identity for S3 resume site"
}

resource "aws_cloudfront_distribution" "resume_cdn" {
  enabled             = true
  default_root_object = "index.html"

  origin {
    domain_name = aws_s3_bucket.resume_site.bucket_regional_domain_name
    origin_id   = "s3-resume-site"

    s3_origin_config {
      origin_access_identity = ""
    }
  }

  default_cache_behavior {
    target_origin_id       = "s3-resume-site"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}

