# ComfyUI VM
resource "proxmox_virtual_environment_vm" "comfyui" {
  name      = "comfyui"
  node_name = "pve-prod-4"
  vm_id     = 131

  clone {
    vm_id     = 9000
    node_name = "pve-prod-1"
    full      = true
  }

  cpu {
    cores   = 8
    sockets = 1
    type    = "host"
  }

  memory {
    dedicated = 12288
  }

  disk {
    datastore_id = "local-zfs"
    interface    = "scsi0"
    size         = 50
  }

  hostpci {
    device  = "hostpci0"
    mapping = "nvidia-4900-01"
    pcie    = true
    rombar  = true
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  initialization {
    datastore_id = "local-zfs"

    ip_config {
      ipv4 {
        address = "10.0.0.131/24"
        gateway = "10.0.0.1"
      }
    }

    user_account {
      keys     = [data.sops_file.proxmox_secrets.data["vm_public_key"]]
      username = "ubuntu"
      password = data.sops_file.proxmox_secrets.data["vm_password"]
    }
  }

  on_boot = true
  started = true

  agent {
    enabled = true
  }
}

# LLM VM
resource "proxmox_virtual_environment_vm" "llm" {
  name      = "llm"
  node_name = "pve-prod-4"
  vm_id     = 132

  clone {
    vm_id     = 9000
    node_name = "pve-prod-1"
    full      = true
  }

  cpu {
    cores   = 12
    sockets = 1
    type    = "host"
  }

  memory {
    dedicated = 98304
  }

  disk {
    datastore_id = "local-zfs"
    interface    = "scsi0"
    size         = 200
  }

  hostpci {
    device  = "hostpci0"
    mapping = "nvidia-5600ti-01"
    pcie    = true
    rombar  = true
  }

  hostpci {
    device  = "hostpci1"
    mapping = "nvidia-5600ti-02"
    pcie    = true
    rombar  = true
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  initialization {
    datastore_id = "local-zfs"

    ip_config {
      ipv4 {
        address = "10.0.0.132/24"
        gateway = "10.0.0.1"
      }
    }

    user_account {
      keys     = [data.sops_file.proxmox_secrets.data["vm_public_key"]]
      username = "ubuntu"
      password = data.sops_file.proxmox_secrets.data["vm_password"]
    }
  }

  on_boot = true
  started = true

  agent {
    enabled = true
  }
}