variable "aws_region" {
  description = "AWS region for deployment."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Short resource name prefix."
  type        = string
  default     = "two-tier-app"
}

variable "environment" {
  description = "Environment label."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC IPv4 CIDR."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Two public subnet CIDRs in different availability zones."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "app_subnet_cidrs" {
  description = "Two private application subnet CIDRs."
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]
}

variable "db_subnet_cidrs" {
  description = "Two isolated database subnet CIDRs."
  type        = list(string)
  default     = ["10.20.21.0/24", "10.20.22.0/24"]
}

variable "ami_id" {
  description = "A current, approved Amazon Linux AMI ID in the selected region."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the sample application fleet."
  type        = string
  default     = "t3.micro"
}

variable "alert_email" {
  description = "Operations email address for SNS alerts; confirm subscription after apply."
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "certificate_arn" {
  description = "ARN of an ACM certificate validated for the application DNS name."
  type        = string
}
