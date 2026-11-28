variable "aws_region" {
  description = "AWS region where resources will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "db_username" {
  description = "Master username for the database."
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Master password for the database."
  type        = string
  sensitive   = true
}

data "http" "myip" {
  url = "https://checkip.amazonaws.com"
}