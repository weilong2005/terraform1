

output "sg_id" {
  value = aws_security_group.prod_sg.id
}

output "ec2_id" {
  value = aws_instance.prod.id
}
