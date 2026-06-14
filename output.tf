output "root_vpc_id" {
  description = "this will retrun the vpc id"
  value=module.network_module.vpc_id // this vpc_id is coming from the output.tf of network_module
}

output "root_vpc_name" {
  description = "this will retrun the vpc name"
  value=module.network_module.vpc_name // this vpc_name is coming from the output.tf of network_module
}

output "root_vpc_cidr" {
  description = "this will retrun the vpc cidr"
  value=module.network_module.cidr_block // this cidr_block is coming from the output.tf of network_module
}




output "root_subnet_name" {
  description = "this will retrun the subnet name"
  value=module.network_module.subnet_nam // this subnet_nam is coming from the output.tf of network_module
}

output "root_subnet_id" {
  description = "this will retrun the subnet id"
  value=module.network_module.subnet_id // this subnet_id is coming from the output.tf of network_module
}

output "root_igw_name" {
  description = "this will retrun the gw_name"
  value=module.network_module.gw_name // this gw_name is coming from the output.tf of network_module
}

output "root_rt_name" {
  description = "this will retrun the rt_name"
  value=module.network_module.rt_name // this rt_name is coming from the output.tf of network_module
}


output "root_instance_name" {
  description = "this will retrun the instance name"
  value=module.ec2_module.instance_name // this instance_name is coming from the output.tf of ec2_module
}

output "root_instance_id" {
  description = "this will retrun the instance id"
  value=module.ec2_module.instance_id // this instance_id is coming from the output.tf of ec2_module
}

output "root_instance_public_ip" {
  description = "this will retrun the instance public ip"
  value=module.ec2_module.public_ip // this public_ip is coming from the output.tf of ec2_module
}

output "root_sg_id" {
  description = "this will retrun the security group id"
  value=module.ec2_module.sg_id // this sg_id is coming from the output.tf of ec2_module
}