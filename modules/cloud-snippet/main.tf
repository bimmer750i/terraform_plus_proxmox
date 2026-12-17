resource "proxmox_virtual_environment_file" "cloud-snippet" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = var.node_name

  source_raw {
    data      = var.user_data
    file_name = var.cloud_init_file_name
  }

  lifecycle {
    prevent_destroy = false
  }

}