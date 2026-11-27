variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "environment_tags" {
  type = map(string)
  default = {
    project = "acme-cost-optimization"
  }
}
