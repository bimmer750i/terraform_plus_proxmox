terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.endpoint
  api_token = var.api_token
  insecure = true
  ssh {
    agent = true
    username = "terraform"
    private_key = file(var.ssh_key_location)
    node {
      address = var.node_address
      port = var.node_port
      name    = var.node_name
    }
  }
}
