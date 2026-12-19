instance_type = "t3.micro"

security_groups = {
  name = "dev-sg"
  tags = {
    Name        = "dev-sg"
    Environment = "dev"
    Project     = "100dayswithcloud"
    Owner       = "dev"
    ManagedBy   = "terraform"
  }
}
