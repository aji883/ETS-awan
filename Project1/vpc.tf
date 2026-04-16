resource "aws_vpc" "ets-vpc-aji-sultan-009" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "ets-vpc-aji-sultan-009"
  }
}

resource "aws_subnet" "ets-public-subnet-aji-sultan-009" {
  vpc_id                  = aws_vpc.ets-vpc-aji-sultan-009.id
  cidr_block              = "10.0.0.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = "us-west-2a"
  tags = {
    Name = "ets-public-subnet-aji-sultan-009"
  }
}

resource "aws_internet_gateway" "ets-igw-aji-sultan-009" {
  vpc_id = aws_vpc.ets-vpc-aji-sultan-009.id
  tags = {
    Name = "ets-igw-aji-sultan-009"
  }
}

resource "aws_route_table" "ets-public-rt-aji-sultan-009" {
  vpc_id = aws_vpc.ets-vpc-aji-sultan-009.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ets-igw-aji-sultan-009.id
  }
  tags = {
    Name = "ets-public-rt-aji-sultan-009"
  }
}

resource "aws_route_table_association" "ets-public-rta-aji-sultan-009" {
  subnet_id      = aws_subnet.ets-public-subnet-aji-sultan-009.id
  route_table_id = aws_route_table.ets-public-rt-aji-sultan-009.id
}