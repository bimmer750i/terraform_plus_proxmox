variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}

output "file_name" {
  value = proxmox_download_file.debian_disk_image.file_name
}
