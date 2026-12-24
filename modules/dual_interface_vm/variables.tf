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
  outer_address ( string like 192.168.1.2/24)
  outer_address_gateway (string like 192.168.1.1)
  inner_address (string like 192.168.2.2/24)
  EOF
  type = object({
    outer_address = string
    outer_address_gateway = string
    inner_address = string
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