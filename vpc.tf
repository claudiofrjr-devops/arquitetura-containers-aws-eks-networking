resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = var.environment
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "main" {
  count = length(var.vpc_additional_cidrs)
  # count = length(var.vpc_additional_cidrs) > 0 ? 1 : 0
  # count = length(var.vpc_additional_cidrs) > 0 ? length(var.vpc_additional_cidrs) : 0

  vpc_id     = aws_vpc.main.id
  cidr_block = var.vpc_additional_cidrs[count.index]

  depends_on = [aws_vpc.main]

}