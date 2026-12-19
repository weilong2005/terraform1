

module "network" {
  source      = "git::https://github.com/weilong2005/vpc.git?ref=v1.1.0"
  cidr        = var.cidr
  environment = var.environment
  tags        = var.tags
}


resource "aws_subnet" "subnets" {
  for_each                = { for subnet in var.subnets : subnet.cidr_block => subnet }
  vpc_id                  = module.network.vpc_id
  availability_zone       = each.value.availability_zone
  cidr_block              = each.value.cidr_block
  map_public_ip_on_launch = false
  tags                    = each.value.tags
}

