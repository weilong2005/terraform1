
output "vpc_id" {
  value =  module.network.vpc_id
}

output "subnet_ids" {
  value = [for subnet in aws_subnet.subnets : subnet.id]
}
