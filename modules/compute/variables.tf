variable "admin_username" {
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  type        = string
  default     = "C:\\Users\\loulo\\.ssh\\id_rsa.pub"
}

variable "vm_size_dev" { 
  description = "Taille de la machine virtuelle pour l'environnement de développement"
  type        = string
  default     = "Standard_B1s"
}

variable "vm_size_prod" { 
  description = "Taille de la machine virtuelle pour l'environnement de production"
  type        = string
  default     = "Standard_D2s_v3"
}

locals{
    vm_size_ = { 
        dev = var.vm_size_dev 
        prod = var.vm_size_prod }
}