provider "aws" {
  region = "us-west-2"
}

resource "aws_vpc" "vpc_Reo_Savero" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "VPC_Reo_Savero"
  }
}

resource "aws_subnet" "public_subnet_Reo_Savero" {
  vpc_id                  = aws_vpc.vpc_Reo_Savero.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet_Reo_Savero"
  }
}

resource "aws_internet_gateway" "igw_Reo_Savero" {
  vpc_id = aws_vpc.vpc_Reo_Savero.id

  tags = {
    Name = "IGW_Reo_Savero"
  }
}

resource "aws_route_table" "router_Reo_Savero" {
  vpc_id = aws_vpc.vpc_Reo_Savero.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_Reo_Savero.id
  }

  tags = {
    Name = "Router_Reo_Savero"
  }
}

resource "aws_route_table_association" "rta_Reo_Savero" {
  subnet_id      = aws_subnet.public_subnet_Reo_Savero.id
  route_table_id = aws_route_table.router_Reo_Savero.id
}

resource "aws_security_group" "sg_Reo_Savero" {
  name        = "sg_Reo_Savero"
  description = "Allow limited inbound external traffic"
  vpc_id      = aws_vpc.vpc_Reo_Savero.id

  ingress {
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol    = "tcp"
    from_port   = 8080
    to_port     = 8080
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Security_Group_Reo_Savero"
  }
}

resource "tls_private_key" "rsa" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key_Reo_Savero" {
  filename = "keyPair_Reo_Savero.pem"
  content  = tls_private_key.rsa.private_key_pem
}

resource "aws_key_pair" "key_pair_Reo_Savero" {
  key_name   = "keyPair_Reo_Savero"
  public_key = tls_private_key.rsa.public_key_openssh
}

resource "aws_instance" "ec2_Reo_Savero" {
  ami                    = "ami-0b75f821522bcff85"
  instance_type          = "t3.micro" 
  key_name               = aws_key_pair.key_pair_Reo_Savero.key_name
  subnet_id              = aws_subnet.public_subnet_Reo_Savero.id
  vpc_security_group_ids = [aws_security_group.sg_Reo_Savero.id]
  user_data              = file("scriptku.sh")

  tags = {
    Name = "EC2_Instance_Reo_Savero"
  }
}

output "ec2_public_ip" {
  value = aws_instance.ec2_Reo_Savero.public_ip
}