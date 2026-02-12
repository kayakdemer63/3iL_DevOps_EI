variable "env" {
  description = "Environnement (dev, prod)"
  type        = string
  default     = "${terraform.workspace}"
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