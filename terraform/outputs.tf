output "instance_id" {
  description = "DEV EC2 instance ID"
  value       = aws_instance.dev.id
}

output "instance_public_ip" {
  description = "DEV EC2 public IP"
  value       = aws_instance.dev.public_ip
}

output "instance_private_ip" {
  description = "DEV EC2 private IP"
  value       = aws_instance.dev.private_ip
}

output "instance_ami" {
  description = "Selected RHEL AMI"
  value       = aws_instance.dev.ami
}

output "security_group_id" {
  description = "DEV security group ID"
  value       = aws_security_group.dev_sg.id
}
