variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}
variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "enterprise-cicd"
}
variable "project_name" {
  description = "Project name"
  type        = string
  default     = "enterprise-cicd"
}
variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.20.0.0/16"
}
variable "availability_zones" {
  description = "Availability Zones"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}
variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}
variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]
}