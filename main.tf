terraform {
    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 4.1"
        }
    }
}

module "network" {
  source = "./modules/network"
}

module "compute" {
  source = "./modules/compute" 
}