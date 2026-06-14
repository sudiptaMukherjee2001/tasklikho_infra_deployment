resource "aws_security_group" "tasklikho-sg" {
  name        = "tasklikho-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = var.vpc_id

  tags = {
    Name = "tasklikho-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_https_inbound" {
  security_group_id = aws_security_group.tasklikho-sg.id
  cidr_ipv4         = var.cidr_block
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_ingress_rule" "allow_http_inbound" {
  security_group_id = aws_security_group.tasklikho-sg.id
  cidr_ipv4         = var.cidr_block
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_inbound" {
  security_group_id = aws_security_group.tasklikho-sg.id
  cidr_ipv4         = var.cidr_block
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_instance" "tasklikho_instance" {
  ami           = var.ami_id
  vpc_security_group_ids = [aws_security_group.tasklikho-sg.id] # this [] is used because vpc_security_group_ids is a list of security group IDs, and we are passing a single security group ID in this case. The square brackets [] are used to create a list with one element, which is the ID of the security group we created earlier.
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  tags = {
    Name = var.instance_name
  }
}