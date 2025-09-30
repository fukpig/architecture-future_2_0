output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The VPC ID"
}

output "alb_dns_name" {
  value       = aws_lb.app_alb.dns_name
  description = "Public DNS of ALB"
}

output "bastion_public_ip" {
  value       = aws_instance.bastion.public_ip
  description = "Bastion host public IP"
}

output "app_asg_name" {
  value       = aws_autoscaling_group.app_asg.name
  description = "Name of the application ASG"
}

output "db_private_ip" {
  value       = aws_instance.db.private_ip
  description = "Private IP of DB VM"
}
