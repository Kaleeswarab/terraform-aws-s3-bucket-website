provider "aws" {
  region = var.aws_region
}

module "vpc_aws" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.5.0"

  name            = var.aws_vpc_name
  cidr            = var.aws_vpc_cidr_block
  azs             = var.aws_azs
  private_subnets = var.aws_vpc_private_subnets
  public_subnets  = var.aws_vpc_public_subnets

  enable_nat_gateway = var.aws_enable_nat_gateway

  tags = var.tags
}

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "5.5.0"

  count                  = 2
  name                   = "ec2-instance-${count.index}"
  ami                    = var.ami_id
  instance_type          = var.aws-instance-type
  subnet_id              = module.vpc_aws.public_subnets[0]
  vpc_security_group_ids = [module.vpc_aws.default_security_group_id]

  tags = var.tags

}

module "website_s3_bucket" {
  source      = "./modules/aws-s3-bucket-static-website"
  bucket_name = "kalees-aws-dec-18-2026"
  aws_s3_tags = var.tags
}



