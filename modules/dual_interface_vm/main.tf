resource "proxmox_virtual_environment_vm" "dual_interface_vm" {
  node_name = var.node_name
  stop_on_destroy = true

  cpu {
    cores = var.vm_specs.cores
  }

  memory {
    dedicated = var.vm_specs.memory
  }

  disk {
    interface = "virtio0"
    file_id = var.disk_file_id
    size = var.vm_specs.disk_size
  }

  network_device {
    bridge = "vmbr0"
  }
  network_device {
    bridge = "vmbr1"
  }

  initialization {
    user_data_file_id = var.user_data_file_id
    # config for vmbr0
    ip_config {
      ipv4 {
        gateway = var.network_config.outer_address_gateway
        address = var.network_config.outer_address
      }
    }
    # config for vmbr1
    ip_config {
      ipv4 {
        address = var.network_config.inner_address
      }
    }

  }
}