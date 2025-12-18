variable "bucket_name" {
  type = string
  default = "my_aws_s3_bucket"
}

variable "aws_s3_tags" {
  type = map(string)
  default = {

  }
}