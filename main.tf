terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc07"
    }
  }
}

# 2. Configurar los datos de conexión (Esto es lo que falta)
provider "proxmox" {
  pm_api_url          = var.pm_api_url
  pm_api_token_id     = var.pm_api_token_id
  pm_api_token_secret = var.pm_api_token_secret
  pm_tls_insecure     = true # O false si tienes certificados válidos
}

module "postgres_primary" {
  source    = "./modules/proxmox_vm"
  vm_name   = "db-master-01"
  vm_ip     = "192.168.1.202/24"
  memory    = 2048
  cpu_cores = 4
}

module "postgres_replica" {
  source    = "./modules/proxmox_vm"
  vm_name   = "db-replica-01"
  vm_ip     = "192.168.1.203/24"
  memory    = 2048
  cpu_cores = 2
}
