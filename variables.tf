variable "api_token" {
  description = "A variable user for defining token for terraform provider connection"
  type = string
  ephemeral = true
}

variable "ssh_key_location" {
  description = "Your ssh key location"
  type = string
  ephemeral = true
}

variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}

variable "node_address" {
  description = "A variable for node address"
}
