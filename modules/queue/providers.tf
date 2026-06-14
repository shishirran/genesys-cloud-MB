terraform {

  //required_version = ">=1.5"

  required_providers {

    genesyscloud = {
      source  = "mypurecloud/genesyscloud"
      version = "1.81.0"
    }
  }
}

provider "genesyscloud" {

  oauthclient_id     = var.client_id
  oauthclient_secret = var.client_secret

  aws_region = var.aws_region
}