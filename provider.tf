terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }
}

provider "proxmox" {
  endpoint = "https://192.168.1.80:8006/"
  api_token = var.api_token
  insecure = true
  ssh {
    agent = true
    username = "terraform"
    private_key = file(var.ssh_key_location)
    node {
      address = "192.168.1.80"
      name    = var.node_name
    }
  }
}
