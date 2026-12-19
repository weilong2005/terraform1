


data "aws_vpc" "main_vpc" {
  id = var.vpc_id
}
data "aws_subnet" "subnet" {
  id = var.subnet_id
}


resource "aws_security_group" "prod_sg" {
  vpc_id = data.aws_vpc.main_vpc.id
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "prod" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = var.instance_type
  subnet_id       = data.aws_subnet.subnet.id
  vpc_security_group_ids = [aws_security_group.prod_sg.id]
  tags            = var.tags
}
