
output "vpc_dev_id" {
  value = module.vpc_dev.vpc_id
}

output "vpc_prod_id" {
  value = module.vpc_prod.vpc_id
}