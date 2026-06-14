terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

module "network_module" {
  source   = "./network_module"
  vpc_name = "tasklikho_vpc"
  vpc_cidr = "10.0.0.0/16"
  subnet_cidr = "10.0.1.0/24"
  subnet_name = "tasklikho_subnet"
  igw_name= "tasklikho_igw"
  destination="0.0.0.0/0"
}


module "ec2_module" {
  source = "./ec2_module"
  vpc_id = module.network_module.vpc_id
  cidr_block= module.network_module.cidr_block
  subnet_id= module.network_module.subnet_id
  ami_id = "ami-0f8a61b66d1accaee"
  instance_type = "t3.micro"
  instance_name = "tasklikho_instance"

}