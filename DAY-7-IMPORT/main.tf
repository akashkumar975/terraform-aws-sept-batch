provider "aws" {
  region = "ap-south-1"
}
import {
  to = aws_s3_bucket.my_bucket
  id = "bucket-s3123234"   # 🔹 Replace with the actual bucket name
}
