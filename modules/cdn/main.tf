resource "aws_cloudfront_origin_access_control" "cdn_only" {
    name = var.name
    origin_access_control_origin_type = "s3"
    signing_behavior = "always"
    signing_protocol = "sigv4"
  
}
locals {
  origin_id="S3origin"
}

resource "aws_cloudfront_distribution" "my_distrubution" {
    default_root_object = index.html
    enabled = true
    price_class = "PriceClass_200"
    restrictions {
    geo_restriction {
      restriction_type = none
    }
  }
    origin {
      domain_name = var.domain_name
      origin_access_control_id = aws_cloudfront_origin_access_control.cdn_only.id
      origin_id = local.origin_id
    }
    default_cache_behavior {
      allowed_methods = ["GET", "HEAD"]
      cached_methods = ["GET","HEAD"]
      target_origin_id = local.origin_id
      forwarded_values {
        query_string = false
        cookies {
          forward = "none"
        }
      }
      viewer_protocol_policy = "allow-all"
      min_ttl = 0
      default_ttl = 3600
      max_ttl = 86400
    }
    viewer_certificate {
    cloudfront_default_certificate = true
  }



  
}