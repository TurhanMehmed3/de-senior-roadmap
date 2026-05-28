provider "aws" {
  region = "us-west-2"
}

resource "aws_s3_bucket" "week_01_s3" {
    bucket_prefix = "week-01-s3"


    tags = {
    Project = "de-senior-roadmap"
    Env = "dev"
    }
}