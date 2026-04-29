
STEP 1: Configure AWS Provider
Connect Terraform to AWS using credentials and region.

provider "aws" {
  region     = us-east-2
  access_key = aaaaaaaa
  secret_key =  bbbbbbb
}
 
 STEP 2: Create VPC Purpose
Create an isolated network in AWS.

resource "aws_vpc" "myvpc" {
  cidr_block = 10.0.0.0/24
  tags = {
    Name = myvpc
  }
}

STEP 3: Create Subnet Purpose
Create a subnet inside the VPC.

resource "aws_subnet" "mysubnet" {
  vpc_id            = fggfgshbjsjh 
  cidr_block        = 10.0.0.0/25
  availability_zone = "us-east-2a
  tags = {
    Name = mysubnet
  }
}
Notes
	• Subnet CIDR must be inside VPC CIDR
	• AZ must belong to the selected region

STEP 4: Internet Gateway Purpose
Allow internet access to VPC.

resource "aws_internet_gateway" "mygateway" {
  vpc_id =  ghfsjkhkklsx 
  tags = {
    Name = "mygateway"
  }
}


