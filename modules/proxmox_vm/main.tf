terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc07"
    }
  }
}

resource "proxmox_vm_qemu" "db_server" {
  name        = var.vm_name
  target_node = var.target_node
  memory      = var.memory

  # --- Usamos el bloque CPU moderno para evitar el Warning ---
  cpu {
    cores = var.cpu_cores
    type  = "host"
  }

  # --- ¡ESTO ES LO QUE FALTA! ---
  clone      = "ubuntu-2404-template" # CAMBIA ESTO por el nombre real de tu plantilla
  full_clone = true

  # --- Configuración de Arranque ---
  boot = "order=scsi0" # Solo scsi0 para que no intente buscar en el CD de Cloud-init

  scsihw    = "virtio-scsi-pci"
  os_type   = "cloud-init"
  ipconfig0 = "ip=${var.vm_ip},gw=192.168.1.1"

  # --- Almacenamiento ---
  disk {
    slot     = "scsi0"
    size     = "20G"
    type     = "disk"
    storage  = "local-lvm"
    iothread = true
  }

  disk {
    slot    = "ide2"
    type    = "cloudinit"
    storage = "local-lvm"
  }

  # --- Red y Acceso ---
  network {
    id     = 0
    model  = "virtio"
    bridge = "vmbr0"
  }

  ciuser  = "dbre_admin"
  sshkeys = <<EOF
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDJswz5WO42EyWZkLPfI7dj2aGvqpUDs71oAtp05Z3IN8iAQnIYYjv7mCp45iK5vAMD7fZ+5sGLHE1Bre0nFecx16z6qKf4cYEuaPqSv4jwo2ker6BTKKaDs+s20KRD97u+Pis6Ajq5UNtgFQeYi0rDJiuHWB1inNLwm50iZVB0nmvwrIzL7HbsTWDnVbC4HtTflqbmH8y1/B7wMmSWpA11KHhYD9xdqb6tqPtVkzrSQLQmVqEtkmYCeniPqU2MBXtkuudmDLLzsggeuXzHdTKpr57RFDy/TYpyPxi1NOQbrvlY4CUwow2li0IE7ki4nAW4GecgdpYy7OpD0IRXBpNOa2VvtOkn5ocRes0ArpksgjAIrW1i7wsJD81oQuC7sFWKR/ampBlAX+e4XlKZxc3N12beH3LW71WBJT2mF3jbzTal2Wz7sFWE6OMI0ZKRPZyY/B1ttJ9DERsL0jSi4pR01V4QopRjkGhre0A0coVnweOnJtJTnbtmMhDSmQnMLvWE7wmXdTCPVOk/8wnHDh8JLNiiGDsD/ECDheBdMctS2HVs5NlL2RKA+5yMW+WHqkMNFNJsrYrJJdmuVw0eP9oCWkygwrE2iOrwgs7XbnGOlLLtbeOfu3LhPgEuE4WkzscRsf5eUB/2gNbG8Z1cTqPd6Jc+exKtbVvr06w+GmQOwQ== daniel@DBREClient
  EOF

  timeouts {
    create = "15m"
    update = "15m"
  }

  #  ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDAXmpRbnDaAdbaKHwK+UyzVHUFxAMJVvMGnbnxf0Ty0D7+Y0FRmpSA66BfKjXs5UIgaUGsQDwhzRlNKGN2XvKekBB2Y3mbzlBZ8YIP7RE2xR3XiuxQAOPMfWiqFyYO2x3U0kj8PxAl8kmmPD+bLBk04ADQMFWLpx+1Xeu/5kAaNkCO5cJ0f0HI+Oj0DiJfMExS0rUedj82IIjen2gG1Tz2rZQhJxf0L8IjTStFvsczRLoA6FUa5HF7g+zq3gxz2VaTVT51PaY67J4c3H54s4uDEeBJdwkrDtsByNyZ2t71tDBsAx8A4Nx3hCn429WFt2aN+oWQFIXB0xaEn0lLDiW5vl5ai0XoS4Ndw4yCXcnkwCWwWTEATxc9ZI2wOxeZM+KXr3/exCJWG0+LPtQAHIv/7mvh8NLyCiukR/L+vFbqB/uroF793KZgg9e7R9Li8iqKzHSUMwtQ2+YzEmDhEZpqw0bNfBLsF7aN6v/WmWkzlAtfKwXVPMte+MWn8wJkIxk= dagomez@Daniels-Air.fibertel.com.ar


}
