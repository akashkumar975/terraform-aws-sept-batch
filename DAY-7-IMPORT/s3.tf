# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "bucket-s3123234"
resource "aws_s3_bucket" "my_bucket" {
  bucket              = "bucket-s3123234"
  bucket_prefix       = null
  force_destroy       = false
  object_lock_enabled = false
  region              = "ap-south-1"
  tags                = {}
  tags_all            = {}
}
