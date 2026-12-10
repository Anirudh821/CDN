resource "random_bytes" "suffix" {
    length = 4
  
}

resource "aws_s3_bucket" "source_bucket" {
    bucket = var.source_bucket
}

resource "aws_s3_bucket_public_access_block" "block-public" {
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
    bucket = aws_s3_bucket.source_bucket.id
  
}

resource "aws_s3_object" "file_add" {
    for_each = fileset("${path.module}/locomotive-dashboard","**")
    key = each.value
    source = "${path.module}/locomotive-dashboard/${each.value}"
    bucket = aws_s3_bucket.source_bucket.id
    etag = filemd5("${path.module}/locomotive-dashboard/${each.value}")
    content_type = lookup(
        {
            html="text/html",
            css="text/css"
        },split(".",each.value)[length(split(".",each.value))-1],"application/octet-stream")
}

resource "aws_s3_bucket_policy" "allow_cdn" {
    policy = data.aws_iam_policy_document.my_roles.id
    bucket = aws_s3_bucket.source_bucket.id
}

data "aws_iam_policy_document" "my_roles" {
    statement {
        principals {
            type = "Service"
            identifiers =["cloudfront.amazonaws.com"]
        }
        actions=["s3:GetObject"]
        resources=["${aws_s3_bucket.source_bucket.arn}/*"]
        condition {
            test="StringEquals"
            variable="AWS:SourceArn"
            values=[var.cdn_arn]
        }
    }
  
}

