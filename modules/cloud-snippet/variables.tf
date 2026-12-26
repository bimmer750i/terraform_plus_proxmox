variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}

variable "user_data" {
  description = "A variable for user data for a snippet"
}

variable "cloud_init_file_name" {
  description = "A variable for defining cloud-init file name"
}

output "cloud-snippet-id" {
  value = proxmox_virtual_environment_file.cloud-snippet.id
}