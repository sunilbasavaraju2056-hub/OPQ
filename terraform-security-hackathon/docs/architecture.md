# Architecture

A VPC contains public and private subnets, an internet gateway, route tables, an application EC2 instance in the public subnet, an IAM role, and an application S3 bucket. The corrected design should keep management access private, encrypt storage, restrict IAM, enable EC2 monitoring and metadata protections, add flow logs, and use consistent tags.
