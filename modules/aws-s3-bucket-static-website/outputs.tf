output "domain" {
 value = aws_s3_bucket_website_configuration.s3_bucket.website_domain  
}

output "arn" {
 value = aws_s3_bucket.s3_bucket.arn  
}

output "name" {
 value = aws_s3_bucket.s3_bucket.id  
}