resource "aws_s3_bucket" "images" {
  bucket = var.bucket_name
 
  tags   = {
    Environment = var.environment
  }
}