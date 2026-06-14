terraform {

  backend "s3" {

    bucket = "genesys-terraform-state"

    key = "prod/terraform.tfstate"

    region = "eu-west-1"
  }
}