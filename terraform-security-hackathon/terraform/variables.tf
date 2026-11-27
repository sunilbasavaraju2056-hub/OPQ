variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "hackathon"
}

variable "synthetic_dummy_access_key" {
  type      = string
  default   = "AKIAIOSFODNN7EXAMPL"
  sensitive = true
}

variable "synthetic_dummy_secret_key" {
  type      = string
  default   = "wJalrXUtnFEMI/SYNTHETIC/NOT-A-REAL-KEY"
  sensitive = true
}
