# ======================
# VPC Configuration
# ======================
variable "vpc_cidr" {
  description = "CIDR range for the custom VPC"
}

variable "vpc_tenancy" {
  description = "Tenancy option for VPC (default or dedicated)"
}

variable "vpc_tag" {
  description = "Tag name for the VPC resource"
}


# ======================
# Public Subnet
# ======================
variable "subnet_pub_cidr" {
  description = "CIDR block for the public subnet"
}

variable "subnet_pub_az" {
  description = "Availability Zone where the public subnet is created"
}

variable "subnet_pub_tag" {
  description = "Name tag for the public subnet"
}


# ======================
# Private Subnet
# ======================
variable "subnet_pvt_cidr" {
  description = "CIDR block for the private subnet"
}

variable "subnet_pvt_az" {
  description = "Availability Zone where the private subnet is created"
}

variable "subnet_pvt_tag" {
  description = "Name tag for the private subnet"
}


# ======================
# Internet Gateway
# ======================
variable "igw_tag" {
  description = "Name tag for the Internet Gateway"
}


# ======================
# Public Route Table
# ======================
variable "rt_pub_cidr" {
  description = "CIDR for the public route (typically 0.0.0.0/0)"
}

variable "rt_pub_tag" {
  description = "Name tag for the public route table"
}


# ======================
# Elastic IP for NAT Gateway
# ======================
variable "eip_domain" {
  description = "Domain option for the Elastic IP (should be 'vpc')"
}

variable "eip_tag" {
  description = "Name tag for the Elastic IP"
}


# ======================
# NAT Gateway
# ======================
variable "natgw_tag" {
  description = "Name tag for the NAT Gateway"
}


# ======================
# Private Route Table
# ======================
variable "rt_pvt_cidr" {
  description = "CIDR for the private route (typically 0.0.0.0/0)"
}

variable "rt_pvt_tag" {
  description = "Name tag for the private route table"
}


# ======================
# EC2 in Public Subnet
# ======================
variable "pub_ami" {
  description = "AMI ID for the EC2 instance in the public subnet"
}

variable "pub_type" {
  description = "Instance type for the EC2 instance in the public subnet"
}

variable "pub_key" {
  description = "Key pair name for SSH access to the public EC2 instance"
}

variable "pub_ec2_tag" {
  description = "Name tag for the public EC2 instance"
}


# ======================
# EC2 in Private Subnet
# ======================
variable "pvt_ami" {
  description = "AMI ID for the EC2 instance in the private subnet"
}

variable "pvt_type" {
  description = "Instance type for the EC2 instance in the private subnet"
}

variable "pvt_key" {
  description = "Key pair name for SSH access to the private EC2 instance"
}

variable "pvt_ec2_tag" {
  description = "Name tag for the private EC2 instance"
}