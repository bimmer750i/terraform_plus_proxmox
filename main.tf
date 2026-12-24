module "disk_image" {
  source           = "./modules/debian_disk_image"
}

module "nginx-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "nginx-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/nginx-cloud-init.yaml.tpl", {
    hostname = "nginx",
    ssh_public_key = trimspace(file("./ssh/nginx/nginx.pub"))
  })
}

module "local-network" {
  source = "./modules/network"
  network_name = "vmbr1"
}

module "nginx-vm" {
  depends_on = [module.local-network]
  source            = "./modules/nginx_vm"
  disk_file_id      = module.disk_image.disk_id
  user_data_file_id = module.nginx-cloud-snippet.cloud-snippet-id
  vm_specs = {
    cores = 1
    memory = 1024
    disk_size = 10
  }
  network_config = {
    outer_address = "192.168.1.70/24"
    outer_address_gateway = "192.168.1.254"
    inner_address = "192.168.2.2/24"
  }
}