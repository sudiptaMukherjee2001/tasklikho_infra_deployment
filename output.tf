output "root_vpc_name" {
  description = "this will retrun the vpc name"
  value=module.network_module.vpc_name // this vpc_name is coming from the output.tf of network_module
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
