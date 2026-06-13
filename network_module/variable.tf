variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  }

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}


variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}
variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
}


variable "igw_name" {
  description = "Name of the internet gateway"
  type        = string
}

variable "destination" {
  description = "Destination CIDR block for the route"
  type        = string
}
