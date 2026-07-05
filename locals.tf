locals {
  project = "2tier"

  name  = {
  vpc = "VPC_1"
  public_subnet = "public_subnet"
  private_subnet = "private_subnet"
  private_subnet1 = "private_subnet1"
  internet_gw = "IGW1"
  public_route = "public_route"
  private_route = "private_route"
  db_subnet_group = "mydbgroup"
  nat_gateway = "NGW1"
  web_instance = "web_server"
  bastion_host = "bastion_server"
  rds_name = "my_rds"
  web_security = "web_sg"
  bastion_security = "bastion_sg"
  rds_security = "rds_sg"
}
}


