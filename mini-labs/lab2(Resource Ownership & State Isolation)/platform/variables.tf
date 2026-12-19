

variable "cidr" {
  type = string
}
variable "tags" {
  type = map(string)
}

variable "dns_hostname" {
  type    = bool
  default = false
}

variable "instance_tenancy" {
  type    = string
  default = "default"
}

variable "environment" {
  type = string
}

variable "subnets" {
  type = list(object({
    cidr_block        = string
    availability_zone = string
    tags              = map(string)
  }))
  validation {
    condition     = length(var.subnets) <= 2
    error_message = "error"
  }
}

# variable "security_groups" {
#   type = list(object({

#     name = string
#     tags = map(string)
#   }))

#   validation {
#     condition     = length(var.security_groups) <= 2
#     error_message = "error"
#   }
# }
