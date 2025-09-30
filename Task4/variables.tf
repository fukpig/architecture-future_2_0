variable "project" {
  type        = string
  description = "Project name prefix for tagging and naming."
}

variable "region" {
  type        = string
  description = "AWS region."
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR for the VPC."
  default     = "10.0.0.0/16"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones to use."
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for public subnets."
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for private subnets."
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name for SSH."
}

variable "ssh_allowed_cidrs" {
  type        = list(string)
  description = "CIDRs allowed to SSH to bastion."
  default     = ["0.0.0.0/0"]
}

variable "app_port" {
  type        = number
  description = "Application port behind ALB."
  default     = 8080
}

variable "db_port" {
  type        = number
  description = "Database port (for demo uses MariaDB)."
  default     = 3306
}

variable "bastion_instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "app_instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  type        = string
  default     = "t3.small"
}

variable "bastion_root_size_gb" {
  type        = number
  default     = 8
}

variable "app_root_size_gb" {
  type        = number
  default     = 8
}

variable "db_root_size_gb" {
  type        = number
  default     = 8
}

variable "db_data_size_gb" {
  type        = number
  default     = 20
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Common tags."
}
