# VPC
vpc_cidr     = "10.0.0.0/16"
vpc_tenancy  = "default"
vpc_tag      = "rohan-vpc"

# Public subnet
subnet_pub_cidr = "10.0.1.0/24"
subnet_pub_az   = "us-west-1c"
subnet_pub_tag  = "rohan-public-subnet"

# Private subnet
subnet_pvt_cidr = "10.0.2.0/24"
subnet_pvt_az   = "us-west-1b"
subnet_pvt_tag  = "rohan-private-subnet"

# Internet Gateway
igw_tag = "rohan-IGW"

# Public route table
rt_pub_cidr = "0.0.0.0/0"
rt_pub_tag  = "rohan-pub-RT"

# Elastic IP
eip_domain = "vpc"
eip_tag    = "rohan-EIP"

# NAT Gateway
natgw_tag = "rohan-NAT-GW"

# Private route table
rt_pvt_cidr = "0.0.0.0/0"
rt_pvt_tag  = "rohan-pvt-RT"

# Public EC2
pub_ami      = "ami-0fa3a4915333e2850"
pub_type     = "t3.small"
pub_key      = "rohan-pair-2"
pub_ec2_tag  = "rohan-server-1"

# Private EC2
pvt_ami      = "ami-0fa3a4915333e2850"
pvt_type     = "t3.small"
pvt_key      = "rohan-pair-2"
pvt_ec2_tag  = "rohan-server-2"