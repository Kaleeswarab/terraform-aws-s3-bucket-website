# Input Variable Defintion

variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "aws_azs" {
  type    = list(string)
  default = ["us-west-2a", "us-west-2b", "us-west-2c"]
}

variable "aws_vpc_name" {
  type    = string
  default = "my-aws-vpc"
}

variable "aws_enable_nat_gateway" {
  type    = bool
  default = true
}

variable "aws_vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}


variable "aws_vpc_private_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "aws_vpc_public_subnets" {
  type    = list(string)
  default = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "dev"
    Terraform   = "true"
  }
}

variable "ami_id" {
  default = "ami-00f46ccd1cbfb363e"
}

variable "aws-instance-type" {
  default = "t3.small"
}
