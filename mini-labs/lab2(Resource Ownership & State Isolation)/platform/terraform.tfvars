cidr        = "10.20.0.0/16"
environment = "platform"

tags = {
  Name        = "shared-vpc"
  Environment = "shared"
  Project     = "100dayswithcloud"
  Owner       = "platform"
  ManagedBy   = "terraform"
}

dns_hostname     = true
instance_tenancy = "default"

subnets = [
  {
    cidr_block        = "10.20.1.0/24"
    availability_zone = "ap-southeast-1a"
    tags = {
      Name        = "dev-subnet"
      Environment = "dev"
      Project     = "100dayswithcloud"
      Owner       = "platform"
      ManagedBy   = "terraform"
    }
  },
  {
    cidr_block        = "10.20.2.0/24"
    availability_zone = "ap-southeast-1b"
    tags = {
      Name        = "prod-subnet"
      Environment = "prod"
      Project     = "100dayswithcloud"
      Owner       = "platform"
      ManagedBy   = "terraform"
    }
  }
]
