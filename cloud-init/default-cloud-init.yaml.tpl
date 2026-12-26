#cloud-config
hostname: ${hostname}
users:
  - default
  - name: ${user}
    lock_passwd: true
    groups: sudo
    ssh_authorized_keys:
      - ${ssh_public_key}
    sudo: "ALL=(ALL) NOPASSWD:ALL"
    shell: /bin/bash

package_update: true
packages:
  - ufw
runcmd:
  - ufw allow 22/tcp
  - ufw enable