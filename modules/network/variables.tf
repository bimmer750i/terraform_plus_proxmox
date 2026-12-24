variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}

variable "network_name" {
  description = "A name for your network interface"
}
variable "address" {}