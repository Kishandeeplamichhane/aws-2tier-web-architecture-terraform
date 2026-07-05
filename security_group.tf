resource "aws_security_group" "web_sg" {
  name        = "web-security"
  description = "Security group for Web EC2"
  vpc_id      = aws_vpc.test.id

  tags = {
    Name = local.name.web_security
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web_sg.id
  #cidr_ipv4         = "182.93.68.230/32"
referenced_security_group_id = aws_security_group.bastion_sg.id
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

  resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.web_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
  }

  resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  }

  
  resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.web_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" 
}


resource "aws_security_group" "rds_sg" {
  name        = "rds-security"
  description = "Security group for rds"
  vpc_id      = aws_vpc.test.id

  tags = {
    Name = local.name.rds_security
  }
}


  resource "aws_vpc_security_group_ingress_rule" "sql" {
  security_group_id = aws_security_group.rds_sg.id
  #cidr_ipv4         = "10.0.1.0/24"
  referenced_security_group_id =  aws_security_group.web_sg.id
  from_port         = 3306
  ip_protocol       = "tcp"
  to_port           = 3306
  }

  resource "aws_vpc_security_group_egress_rule" "rds_egress" {
  security_group_id = aws_security_group.rds_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" 
}



resource "aws_security_group" "bastion_sg" {
  name        = "bastion-security"
  description = "Security group for bastion-host"
  vpc_id      = aws_vpc.test.id

  tags = {
    Name = local.name.bastion_security
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh_bastion" {
  security_group_id = aws_security_group.bastion_sg.id
  cidr_ipv4         = var.cidr_ipv4
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


resource "aws_vpc_security_group_egress_rule" "bastion_egress" {
  security_group_id = aws_security_group.bastion_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" 
}
