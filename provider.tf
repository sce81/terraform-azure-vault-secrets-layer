
terraform {
  cloud {
    organization = "HashiCorp_Azure_Org"

    workspaces {
      project = "vault"
      tags    = ["vault-secrets"]
    }
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.79.0"
    }
  }
}



provider "azurerm" {
  features {}
}