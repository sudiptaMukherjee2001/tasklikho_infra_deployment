output "vpc_name" {
  description = "this will retrun the vpc name"
  value=aws_vpc.tasklikho_vpc.tags["Name"]
}

output "vpc_id" {
  description = "this will retrun the vpc id"
  value=aws_vpc.tasklikho_vpc.id
}

output "cidr_block"{
  description = "The CIDR block for the VPC"
  value=aws_vpc.tasklikho_vpc.cidr_block
}

output "subnet_nam" {
  description = "this will retrun the subnet name"
  value=aws_subnet.tasklikho_subnet.tags["Name"]
}
output "subnet_id" {
  description = "this will retrun the subnet id"
  value=aws_subnet.tasklikho_subnet.id
}

output "gw_name" {
  description = "this will retrun the internet gateway name"
  value=aws_internet_gateway.tasklikho_igw.tags["Name"]
}

output "rt_name" {
  description = "this will retrun the route table name"
  value=aws_route_table.tasklikho_rt.tags["Name"]
}