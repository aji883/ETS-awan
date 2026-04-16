provider "aws" {
  region = "us-west-2"
}

resource "aws_vpc" "vpc_Aji_Sultan_009" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "VPC_Aji_Sultan_009"
  }
}

resource "aws_subnet" "public_subnet_Aji_Sultan_009" {
  vpc_id                  = aws_vpc.vpc_Aji_Sultan_009.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "us-west-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public_Subnet_Aji_Sultan_009"
  }
}

resource "aws_internet_gateway" "igw_Aji_Sultan_009" {
  vpc_id = aws_vpc.vpc_Aji_Sultan_009.id

  tags = {
    Name = "IGW_Aji_Sultan_009"
  }
}

resource "aws_route_table" "router_Aji_Sultan_009" {
  vpc_id = aws_vpc.vpc_Aji_Sultan_009.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_Aji_Sultan_009.id
  }

  tags = {
    Name = "Router_Aji_Sultan_009"
  }
}

resource "aws_route_table_association" "rta_Aji_Sultan_009" {
  subnet_id      = aws_subnet.public_subnet_Aji_Sultan_009.id
  route_table_id = aws_route_table.router_Aji_Sultan_009.id
}

resource "aws_security_group" "sg_Aji_Sultan_009" {
  name        = "sg_Aji_Sultan_009"
  description = "Allow limited inbound external traffic"
  vpc_id      = aws_vpc.vpc_Aji_Sultan_009.id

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
    Name = "Security_Group_Aji_Sultan_009"
  }
}

resource "tls_private_key" "rsa" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "private_key_Aji_Sultan_009" {
  filename = "keyPair_Aji_Sultan_009.pem"
  content  = tls_private_key.rsa.private_key_pem
}

resource "aws_key_pair" "key_pair_Aji_Sultan_009" {
  key_name   = "keyPair_Aji_Sultan_009"
  public_key = tls_private_key.rsa.public_key_openssh
}

resource "aws_instance" "ec2_Aji_Sultan_009" {
  ami                    = "ami-00bc7bd739c11da0a" # Debian 12 (us-west-2)
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.key_pair_Aji_Sultan_009.key_name
  subnet_id              = aws_subnet.public_subnet_Aji_Sultan_009.id
  vpc_security_group_ids = [aws_security_group.sg_Aji_Sultan_009.id]
  user_data              = file("scriptku.sh")

  tags = {
    Name = "EC2_Instance_Aji_Sultan_009"
  }
}

output "ec2_public_ip" {
  value = aws_instance.ec2_Aji_Sultan_009.public_ip
}