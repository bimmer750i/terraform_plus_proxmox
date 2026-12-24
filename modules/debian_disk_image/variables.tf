variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}

output "disk_id" {
  value = proxmox_download_file.debian_disk_image.id
}
