# In this configuration we will:
# 1. Set up a new VPC
# 2. Build both public and private subnets
# 3. Attach an Internet Gateway and a NAT Gateway
# 4. Define routing tables for public and private subnets
# 5. Launch EC2 instances into both subnets

# Create the VPC
resource "aws_vpc" "custom_vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = var.vpc_tenancy

  tags = {
    Name = var.vpc_tag
  }
}

# Public subnet
resource "aws_subnet" "subnet_pub" {
  vpc_id                  = aws_vpc.custom_vpc.id
  cidr_block              = var.subnet_pub_cidr
  availability_zone       = var.subnet_pub_az
  tags = {
    Name = var.subnet_pub_tag
  }
}

# Private subnet
resource "aws_subnet" "subnet_pvt" {
  vpc_id                  = aws_vpc.custom_vpc.id
  cidr_block              = var.subnet_pvt_cidr
  availability_zone       = var.subnet_pvt_az
  tags = {
    Name = var.subnet_pvt_tag
  }
}

# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.custom_vpc.id
  tags = {
    Name = var.igw_tag
  }
}

# Public route table with internet access
resource "aws_route_table" "rt_pub" {
  vpc_id = aws_vpc.custom_vpc.id
  route {
    cidr_block = var.rt_pub_cidr
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = var.rt_pub_tag
  }
}

# Associate public subnet with public route table
resource "aws_route_table_association" "assoc_pub" {
  subnet_id      = aws_subnet.subnet_pub.id
  route_table_id = aws_route_table.rt_pub.id
}

# Elastic IP for NAT Gateway
resource "aws_eip" "eip_nat" {
  domain = var.eip_domain
  tags = {
    Name = var.eip_tag
  }
}

# NAT Gateway in public subnet
resource "aws_nat_gateway" "natgw" {
  subnet_id     = aws_subnet.subnet_pub.id
  allocation_id = aws_eip.eip_nat.allocation_id
  tags = {
    Name = var.natgw_tag
  }
}

# Private route table that sends traffic via NAT
resource "aws_route_table" "rt_pvt" {
  vpc_id = aws_vpc.custom_vpc.id
  route {
    cidr_block     = var.rt_pvt_cidr
    nat_gateway_id = aws_nat_gateway.natgw.id
  }
  tags = {
    Name = var.rt_pvt_tag
  }
}

# Associate private subnet with private route table
resource "aws_route_table_association" "assoc_pvt" {
  subnet_id      = aws_subnet.subnet_pvt.id
  route_table_id = aws_route_table.rt_pvt.id
}

# EC2 instance in public subnet
resource "aws_instance" "ec2_pub" {
  ami                         = var.pub_ami
  instance_type               = var.pub_type
  key_name                    = var.pub_key
  subnet_id                   = aws_subnet.subnet_pub.id
  associate_public_ip_address = true

  tags = {
    Name = var.pub_ec2_tag
  }
}

# EC2 instance in private subnet
resource "aws_instance" "ec2_pvt" {
  ami                         = var.pvt_ami
  instance_type               = var.pvt_type
  key_name                    = var.pvt_key
  subnet_id                   = aws_subnet.subnet_pvt.id
  associate_public_ip_address = false

  tags = {
    Name = var.pvt_ec2_tag
  }
}