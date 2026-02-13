resource "aws_vpc" "auto_scaling" {
  cidr_block           = "10.0.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name = "Auto_scaling"
  }
}

resource "aws_internet_gateway" "auto_scaling_igw" {
  vpc_id = aws_vpc.auto_scaling.id
  tags = {
    Name = "auto_scaling_igw"
  }
}

resource "aws_subnet" "public_zone1" {
  vpc_id                  = aws_vpc.auto_scaling.id
  cidr_block              = "10.0.0.0/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"
  tags = {
    Name = "public_zone1"
  }
}

resource "aws_subnet" "public_zone2" {
  vpc_id                  = aws_vpc.auto_scaling.id
  cidr_block              = "10.0.0.16/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1b"
  tags = {
    Name = "public_zone2"
  }
}

resource "aws_subnet" "public_zone3" {
  vpc_id                  = aws_vpc.auto_scaling.id
  cidr_block              = "10.0.0.48/28"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1c"

  tags = {
    Name = "public_zone3"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.auto_scaling.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.auto_scaling_igw.id
  }
  tags = {
    Name = "public_rt"
  }
}

resource "aws_route_table_association" "public_rt_assoc" {
  route_table_id = aws_route_table.public_rt.id
  for_each = {
    "subnet1" = aws_subnet.public_zone1
    "subnet2" = aws_subnet.public_zone2
    "subnet3" = aws_subnet.public_zone3
  }
  subnet_id = each.value.id
}
