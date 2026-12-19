


variable "vpc_id" {
  type = string
}
variable "security_groups" {
  type = object({

    name = string
    tags = map(string)
  })
}

variable "instance_type" {
  type = string
}
variable "tags" {
  type = map(string)
  default = {
   
  }
}
variable "subnet_id" {
  type = string
}
