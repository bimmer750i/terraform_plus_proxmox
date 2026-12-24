variable "node_name" {
  description = "A variable for node name - change in case your proxmox node name is different"
  default = "proxmox"
}
variable "user_data_file_id" {
  description = ""
}
variable "disk_file_id" {
  description = "Disk id (like qcow2, img) to import to this VM. Usually looks like proxmox_download_file.disk_image_name.id"
}
variable "network_config" {
  description = <<-EOF
  Network config:
  inner_address (string like 192.168.2.2/24)
  EOF
  type = object({
    inner_address = string
    inner_address_gateway = string
  })
}
variable "vm_specs" {
  description = "Specs for VM, includes: cores (number), memory (in Mb, number), disk size (in Gb, number)"
  type = object({
    cores = number
    memory = number
    disk_size = number
  })
}