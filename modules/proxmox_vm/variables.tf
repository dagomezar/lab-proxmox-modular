variable "vm_name" {
  type        = string
  description = "Nombre de la máquina virtual de base de datos"
}

variable "target_node" {
  type    = string
  default = "pve0"
}

variable "memory" {
  type    = number
  default = 2048
}

variable "cpu_cores" {
  type    = number
  default = 2
}

variable "vm_ip" {
  type        = string
  description = "IP estática para la VM (formato ip/cidr)"
}



