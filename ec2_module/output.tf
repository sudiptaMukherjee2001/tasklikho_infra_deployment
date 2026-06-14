output "instance_name" {
  value = aws_instance.tasklikho_instance.tags["Name"]
}

output "instance_id" {
  value = aws_instance.tasklikho_instance.id
}

output "public_ip" {
  value = aws_instance.tasklikho_instance.public_ip
}

output "sg_id" {
  value = aws_security_group.tasklikho-sg.id
}