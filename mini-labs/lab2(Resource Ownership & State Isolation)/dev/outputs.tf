

output "sg_id" {
  value = aws_security_group.dev_sg.id
}

output "ec2_id" {
  value = aws_instance.dev.id
}