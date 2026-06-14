
variable "vpc_id" {
  type        = string
  description = "The VPC ID passed from the VPC module"
}


variable "cidr_block" {
  type        = string
  description = "The CIDR block for the VPC"
}

variable "subnet_id" {
  type        = string
  description = "The subnet ID for the EC2 instance"
}

variable "ami_id" {
  type        = string
  description = "The AMI ID for the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "The instance type for the EC2 instance"
}

variable "instance_name" {
  type        = string
  description = "The name for the EC2 instance"
}