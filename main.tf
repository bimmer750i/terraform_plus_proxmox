module "disk_image" {
  source           = "./modules/debian_disk_image"
}

module "cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = module.disk_image.file_name
  user_data            = ""
}
