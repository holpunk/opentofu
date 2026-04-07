output "web_instance_public_ip" {
  value = aws_instance.web.public_ip
}

output "web_instance_id" {
  value = aws_instance.web.id
}

output "app_instance_private_ip" {
  value = aws_instance.app.private_ip
}
