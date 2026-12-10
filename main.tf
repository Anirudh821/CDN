terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = "~>5.0"
    }
    random={
        source = "hashicorp/random"
        version = "~>3.0"
    }
  }
}
provider "aws" {
    region = "ap-south-1"
  
}

module "s3" {
    source = "./modules/s3"
    source_bucket = "anirudh"
    cdn_arn = module.cdn.distrubution_arn
}

module "cdn" {
    source = "./modules/cdn"
    name = "mycloudy"
    domain_name = module.s3.bucket_domain_name
  
}