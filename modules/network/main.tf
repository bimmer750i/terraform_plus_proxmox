resource "proxmox_network_linux_bridge" "local-network" {
  name      = var.network_name
  node_name = var.node_name
  address = var.address
}
