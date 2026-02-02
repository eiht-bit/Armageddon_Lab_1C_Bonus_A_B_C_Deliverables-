variable "project_name" {
  description = "project name is built for success"
  type        = string
  default     = "success"
}

variable "aws_region" {
  description = "AWS Region Virginia Slim."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR (use 10.10.0.0/16 as instructed)."
  type        = string
  default     = "10.10.0.0/16" # TODO: student supplies (done)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs (10.10.1.0/24)."
  type        = list(string)
  default     = ["10.10.1.0/24", "10.10.2.0/24"] # TODO: student supplies (done)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs (10.10.11.0/24)."
  type        = list(string)
  default     = ["10.10.11.0/24", "10.10.12.0/24"] # TODO: student supplies (done)
}

variable "azs" {
  description = "Availability Zones list (match count with subnets)."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"] # TODO: student supplies (done)
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 app host."
  type        = string
  default     = "ami-0532be01f26a3de55" # TODO (done)
}

variable "ec2_instance_type" {
  description = "EC2 instance size for the app."
  type        = string
  default     = "t3.micro"
}

variable "db_engine" {
  description = "RDS engine."
  type        = string
  default     = "mysql"
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Initial database name."
  type        = string
  default     = "labdb" # Students can change (done)(i did not change)
}

variable "db_username" {
  description = "DB master username (students should use Secrets Manager in 1B/1C)."
  type        = string
  default     = "admin" # TODO: student supplies (done)(i did not change)
}

variable "db_password" {
  description = "DB master password (DO NOT hardcode in real life; for lab only)."
  type        = string
  sensitive   = true
  # TODO: student supplies (done)
}

variable "sns_email_endpoint" {
  description = "Email for SNS subscription (PagerDuty simulation)."
  type        = string
  default     = "vincemclean11@yahoo.com" # TODO: student supplies (done)
}