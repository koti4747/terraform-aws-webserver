# Settings you can change without touching the main code.

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-north-1"
}

variable "project" {
  description = "Name prefix used on every resource's Name tag"
  type        = string
  default     = "tf-webserver"
}

variable "instance_type" {
  description = "EC2 server size (t3.micro is free-tier eligible in eu-north-1)"
  type        = string
  default     = "t3.micro"
}
