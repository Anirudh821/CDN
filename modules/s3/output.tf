output "bucket_id" {
    value = aws_s3_bucket.source_bucket.id
  
}

output "bucket_arn" {
    value = aws_s3_bucket.source_bucket.arn
  
}

output "bucket_domain_name" {
    value = aws_s3_bucket.source_bucket.bucket_domain_name
  
}