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

variable "endpoint" {
  description = "A variable for proxmox api endpoint"
}

variable "node_port" {
  description = "A variable for definition of ssh connection port"
  default = 22
}

