variable "project_name" {
  description = "Project name"
  type        = string

}

variable "region" {
  description = "AWS region"
  type        = string

}

variable "environment" {
  description = "Environment name"
  type        = string

}

## Varaiveis para VPC ##

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"

}

variable "vpc_additional_cidrs" {
  type        = list(string)
  description = "Additional CIDR blocks for the VPC"
  default     = []

}


## SUBNETS ##
variable "public_subnets" {
  description = "Lista Publica de Subnets"
  type = list(object({
    name              = string
    cidr              = string
    availability_zone = string
  }))

}

variable "private_subnets" {
  description = "Lista Private de Subnets"
  type = list(object({
    name              = string
    cidr              = string
    availability_zone = string
  }))

}

variable "database_subnets" {
  description = "Lista Database de Subnets"
  default     = []
  type = list(object({
    name              = string
    cidr              = string
    availability_zone = string
  }))

}