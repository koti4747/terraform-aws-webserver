# Values Terraform prints after it finishes building.

output "website_url" {
  description = "Open this in your browser (wait ~1-2 min after apply for the server to boot)"
  value       = "http://${aws_instance.web.public_ip}"
}

output "public_ip" {
  description = "The server's public IP address"
  value       = aws_instance.web.public_ip
}

output "instance_id" {
  description = "The EC2 instance ID"
  value       = aws_instance.web.id
}
