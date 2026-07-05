#VPC

resource "aws_vpc" "test" {
  cidr_block       = "10.0.0.0/16"
 

  tags = {
    Name = local.name.vpc
  }
}

#Subnet
 #Public Subnet

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.test.id
  cidr_block = "10.0.0.0/24"
  availability_zone = "eu-north-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = local.name.public_subnet
  }
}

#private Subnet

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.test.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "eu-north-1a"

  tags = {
    Name = local.name.private_subnet
  }
}
#private subnet
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.test.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "eu-north-1b"

  tags = {
    Name = local.name.private_subnet1
  }
}

#internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.test.id

  tags = {
    Name = local.name.internet_gw
  }
}

#route table
  #public_route_table
resource "aws_route_table" "route1" {
  vpc_id = aws_vpc.test.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
 tags = {
    Name = local.name.public_route
  }
}

#Private_route_table
resource "aws_route_table" "route2" {
  vpc_id = aws_vpc.test.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.NG.id
  }
 tags = {
    Name = local.name.private_route
  }
}



#subnet_associate
 #public association
 resource "aws_route_table_association" "public1" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.route1.id
}

 #private_association
 resource "aws_route_table_association" "private1" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.route2.id
}

#private_association
 resource "aws_route_table_association" "private2" {
  subnet_id      = aws_subnet.private1.id
  route_table_id = aws_route_table.route2.id
}

#For DB subnet group
resource "aws_db_subnet_group" "db_subnet" {
  name       = "db_subnet_group"
  subnet_ids = [aws_subnet.private.id, aws_subnet.private1.id]

  tags = {
    Name = local.name.db_subnet_group
  }
}
#elastic_ip
resource "aws_eip" "lb" {
  domain   = "vpc"
}

resource "aws_nat_gateway" "NG" {
  allocation_id = aws_eip.lb.id
  subnet_id     = aws_subnet.public.id

  tags = {
    Name = local.name.nat_gateway
  }
  depends_on = [aws_internet_gateway.gw]
}




