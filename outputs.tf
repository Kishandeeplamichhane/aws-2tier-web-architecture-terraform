output "vpc_id" {
    value = aws_vpc.test.id
  
}

output "web-public_ip" {
    value =  aws_instance.web.public_ip
}

output "rds_endpoint" {
    value = aws_db_instance.rds.endpoint
  
}

output "bastion_host" {
    value = aws_instance.bastion.public_ip
}



output "database_password" {
  value = var.db_password
  sensitive =  true
}

