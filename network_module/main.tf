#Vpc creation 
resource "aws_vpc" "tasklikho_vpc" {
  cidr_block       = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "tasklikho_subnet" {
  vpc_id     = aws_vpc.tasklikho_vpc.id
  cidr_block = var.subnet_cidr
  map_public_ip_on_launch = true
  tags = {
    Name = var.subnet_name
  }
  depends_on = [aws_vpc.tasklikho_vpc]
}
#Here we are creating an internet gateway and attaching it to the VPC that we created. This will allow the VPC to connect to the internet.
resource "aws_internet_gateway" "tasklikho_igw" {
  vpc_id = aws_vpc.tasklikho_vpc.id

  tags = {
    Name = var.igw_name
  }
  depends_on = [aws_vpc.tasklikho_vpc]
}

#Here we are creating a route table and add the destination route to the internet gateway that we created. This will allow the subnet to route traffic to the internet.
resource "aws_route_table" "tasklikho_rt" {
  vpc_id = aws_vpc.tasklikho_vpc.id

  route {
    cidr_block = var.destination # This route directs all outbound traffic to the internet gateway
    gateway_id = aws_internet_gateway.tasklikho_igw.id
  }
  depends_on = [aws_vpc.tasklikho_vpc]
  

  tags = {
    Name = "tasklikho_rt"
  }
}

#Here  we are associating the route table that we created and attaching it to the subnet that we created. This will allow the subnet to use the route table that we created for routing traffic.
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.tasklikho_subnet.id
  route_table_id = aws_route_table.tasklikho_rt.id
}