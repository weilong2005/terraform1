

module "vpc_dev" {
  source      = "git::https://github.com/weilong2005/vpc.git?ref=v1.1.0"
  cidr        = "10.10.0.0/16"
  environment = "dev"
  tags = {
    Name = "vpc_dev"
  }
}

module "vpc_prod" {
  source      = "git::https://github.com/weilong2005/vpc.git?ref=v1.0.0"
  cidr        = "10.20.0.0/16"
  environment = "prod"
  tags = {
    Name = "vpc_prod"
  }
}
