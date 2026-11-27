output "vpc_id" {
  value = aws_vpc.main.id
}

output "application_instance_id" {
  value = aws_instance.application.id
}
