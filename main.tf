resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr
}

# Public subnets
resource "aws_subnet" "public" {
  count = var.subnet_count

  vpc_id = aws_vpc.myvpc.id

  cidr_block = cidrsubnet(var.vpc_cidr, 8, count.index)

  map_public_ip_on_launch = true

  tags = {
    Name = "public-${count.index}"
  }
}

# Private subnets
resource "aws_subnet" "private" {
  count = var.subnet_count

  vpc_id = aws_vpc.myvpc.id

  cidr_block = cidrsubnet(var.vpc_cidr, 8, count.index + var.subnet_count)

  tags = {
    Name = "private-${count.index}"
  }
}