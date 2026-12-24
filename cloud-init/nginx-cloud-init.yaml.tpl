#cloud-config
hostname: ${hostname}
users:
  - default
  - name: ${hostname}
    lock_passwd: true
    groups: sudo
    ssh_authorized_keys:
      - ${ssh_public_key}
    sudo: "ALL=(ALL) NOPASSWD:ALL"
    shell: /bin/bash

package_update: true
packages:
  - nginx
runcmd:
  - systemctl enable --now nginx
