resource "aws_s3_bucket" "static_website" {
    bucket = var.bucket_name

    tags = {
        Project = var.project_tag
        ManagedBy = "Terraform"
    }
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
    bucket = aws_s3_bucket.static_website.id

    block_public_acls       = false
    block_public_policy     = false
    ignore_public_acls      = false
    restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read_policy" {
    bucket = aws_s3_bucket.static_website.id

    depends_on = [aws_s3_bucket_public_access_block.public_access_block]

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Sid       = "PublicReadGetObject"
                Effect    = "Allow"
                Principal = "*"
                Action    = "s3:GetObject"
                Resource  = "${aws_s3_bucket.static_website.arn}/*" # Permite acceso a TODOS los objetos dentro del bucket
            },
        ]
    })
}

resource "aws_s3_bucket_website_configuration" "website_config" {
    bucket = aws_s3_bucket.static_website.id

    index_document {
        suffix = "index.html"
    }

    error_document {
        key = "error.html"
    }
}

resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.static_website.id
  key    = "index.html"
  source = "index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "error_html" {
  bucket = aws_s3_bucket.static_website.id
  key    = "error.html"
  source = "error.html"
  content_type = "text/html"
}


output "website_endpoint" {
    description = "StaticWeb Endpoint"
    value       = aws_s3_bucket_website_configuration.website_config.website_endpoint
}