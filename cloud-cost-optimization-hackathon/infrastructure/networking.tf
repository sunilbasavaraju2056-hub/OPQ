resource "aws_nat_gateway" "development" {
  allocation_id = "eipalloc-example123"
  subnet_id     = "subnet-example123"
  tags = {
    Name = "development-nat"
  }
}

resource "aws_lb" "unused" {
  name               = "acme-unused-alb"
  load_balancer_type = "application"
  subnets            = ["subnet-example123"]
  tags               = { Name = "unused-alb" }
}
