resource "aws_ebs_volume" "development_old" {
  availability_zone = "us-east-1a"
  size              = 500
  type              = "gp3"
  tags = {
    Name = "unattached-development-volume"
  }
}

resource "aws_ebs_volume" "production_overprovisioned" {
  availability_zone = "us-east-1a"
  size              = 2000
  type              = "io1"
  iops              = 10000
  tags = merge(var.environment_tags, { Name = "overprovisioned-production-volume" })
}

resource "aws_s3_bucket" "application" {
  bucket = "acme-application-data-example"
  tags   = merge(var.environment_tags, { Environment = "production" })
}
