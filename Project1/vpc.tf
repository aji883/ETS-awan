resource "aws_vpc" "ets-vpc-reo-savero" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "ets-vpc-reo-savero"
  }
}

resource "aws_subnet" "ets-public-subnet-reo-savero" {
  vpc_id                  = aws_vpc.ets-vpc-reo-savero.id
  cidr_block              = "10.0.0.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = "us-west-2a"
  tags = {
    Name = "ets-public-subnet-reo-savero"
  }
}

resource "aws_internet_gateway" "ets-igw-reo-savero" {
  vpc_id = aws_vpc.ets-vpc-reo-savero.id
  tags = {
    Name = "ets-igw-reo-savero"
  }
}

resource "aws_route_table" "ets-public-rt-reo-savero" {
  vpc_id = aws_vpc.ets-vpc-reo-savero.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ets-igw-reo-savero.id
  }
  tags = {
    Name = "ets-public-rt-reo-savero"
  }
}

resource "aws_route_table_association" "ets-public-rta-reo-savero" {
  subnet_id      = aws_subnet.ets-public-subnet-reo-savero.id
  route_table_id = aws_route_table.ets-public-rt-reo-savero.id
}