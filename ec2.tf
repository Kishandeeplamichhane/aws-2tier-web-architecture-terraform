resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  key_name = var.key_name
  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_sg.id ]

  tags = {
    Name = local.name.web_instance
  }
  
}

resource "aws_instance" "bastion" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
   key_name = var.key_name

  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.bastion_sg.id ]

  tags = {
    Name = local.name.bastion_host
  }
}

