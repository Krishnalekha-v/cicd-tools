terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.37.0"
    }
  }
  backend "s3" {
    bucket = "devopsa-81"
    key = "expense-jenkins"
    region = "us-east-1"
    dynamodb_table = "devops-81-locking"


  }
}

provider "aws" {
  #configuration options
  region = "us-east-1"
}

