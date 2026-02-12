variable "rg_name" {
  description = "Name of the resource group"
  type        = string
  default = "rg-formation"
}

variable "location" {
  description = "Région Azure"
  type = string
  default = "westeurope"
}

variable "env" {
  description = "Environnement (dev, test, prod)"
  type        = string
  default     = "dev"
}

variable "project" {
  description = "Type of project (EI, TP)"
  type        = string
  default     = "EI"
}

variable "owner" { 
  description = "Project owner" 
  type = string 
  default = "Louan DESHAYES" 
}