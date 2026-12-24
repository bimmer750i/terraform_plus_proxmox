locals {
  base_vm_specs = {
    cores = 1
    memory = 1024
    disk_size = 10
  }
  db_vm_specs = {
    cores = 1
    memory = 2048
    disk_size = 20
  }
}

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

module "default-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "default-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/default-cloud-init.yaml.tpl", {
    hostname = "jumper",
    ssh_public_key = trimspace(file("./ssh/jumphost/jumphost.pub"))
  })
}

module "app-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "docker-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/docker-cloud-init.yaml.tpl", {
    hostname = "app",
    ssh_public_key = trimspace(file("./ssh/app/app.pub"))
  })
}

module "local-network" {
  source = "./modules/network"
  network_name = "vmbr1"
  address = "192.168.2.1/24"
}

module "nginx-vm" {
  depends_on = [module.local-network]
  source            = "./modules/dual_interface_vm"
  disk_file_id      = module.disk_image.disk_id
  user_data_file_id = module.nginx-cloud-snippet.cloud-snippet-id
  vm_specs = local.base_vm_specs
  network_config = {
    outer_address = "192.168.1.70/24"
    outer_address_gateway = "192.168.1.254"
    inner_address = "192.168.2.2/24"
  }
}

module "jumphost-vm" {
  depends_on = [module.local-network]
  source            = "./modules/dual_interface_vm"
  disk_file_id      = module.disk_image.disk_id
  user_data_file_id = module.default-cloud-snippet.cloud-snippet-id
  vm_specs = local.base_vm_specs
  network_config = {
    outer_address = "192.168.1.71/24"
    outer_address_gateway = "192.168.1.254"
    inner_address = "192.168.2.3/24"
  }
}

module "app-vm" {
  depends_on = [module.local-network]
  source            = "./modules/single_interface_vm"
  disk_file_id      = module.disk_image.disk_id
  user_data_file_id = module.app-cloud-snippet.cloud-snippet-id
  vm_specs = {
    cores = 1
    memory = 2048
    disk_size = 15
  }
  network_config = {
    inner_address = "192.168.2.4/24"
    inner_address_gateway = "192.168.2.1"
  }
}