module "nginx-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "nginx-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/nginx-cloud-init.yaml.tpl", {
    user = "proxy-user"
    hostname = "nginx",
    ssh_public_key = trimspace(file("./ssh/nginx/nginx.pub"))
  })
}

module "default-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "default-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/default-cloud-init.yaml.tpl", {
    user = "jumper-user",
    hostname = "jumper",
    ssh_public_key = trimspace(file("./ssh/jumphost/jumphost.pub"))
  })
}

module "app-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "docker-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/docker-cloud-init.yaml.tpl", {
    user = "app_vm_user",
    hostname = "app-vm",
    ssh_public_key = trimspace(file("./ssh/app/app.pub"))
  })
}

module "db-cloud-snippet" {
  source               = "./modules/cloud-snippet"
  cloud_init_file_name = "db-cloud-init.yaml"
  user_data            = templatefile("./cloud-init/db-cloud-init.yaml.tpl", {
    user = "postgres_user",
    hostname = "postgres",
    ssh_public_key = trimspace(file("./ssh/app/app.pub"))
  })
}