instance_type = "t3.micro"

security_groups = {
  name = "prod-sg"
  tags = {
    Name        = "prod-sg"
    Environment = "prod"
    Project     = "100dayswithcloud"
    Owner       = "prod"
    ManagedBy   = "terraform"
  }
}
