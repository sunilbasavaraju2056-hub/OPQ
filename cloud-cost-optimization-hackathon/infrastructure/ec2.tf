terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.82.1"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "dev" {
  ami           = "ami-12345678"
  instance_type = "m5.2xlarge"
  tags = merge(var.environment_tags, {
    Name = "acme-development"
  })
}

resource "aws_instance" "test" {
  ami           = "ami-12345678"
  instance_type = "c5.2xlarge"
  tags = merge(var.environment_tags, {
    Name = "acme-testing"
  })
}

resource "aws_instance" "prod" {
  ami           = "ami-12345678"
  instance_type = "m5.2xlarge"
  tags = merge(var.environment_tags, {
    Environment = "production"
    Owner       = "platform"
  })
}
