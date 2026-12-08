resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "vpc-name"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "public-b-cidr"
  availability_zone = "subnet-az-public-a"

  tags = {
    Name = "subnet-name1"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "public-b-cidr"
  availability_zone = "subnet-az-public-b"

  tags = {
    Name = "subnet-name2"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "private-a-cidr"
  availability_zone = "subnet-az-private-a"

  tags = {
    Name = "subnet-name3"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "private-b-cidr"
  availability_zone = "subnet-az-private-b"

  tags = {
    Name = "subnet-name4"
  }
}