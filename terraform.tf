terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "priyaal-tfstate-2026-848716"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "tf_dynamodb_table"
  }
}