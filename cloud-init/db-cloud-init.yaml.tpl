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
  - postgresql
  - ufw
runcmd:
  - ufw allow 22/tcp
  - ufw allow 5432/tcp
  - ufw enable
  - systemctl enable --now postgresql
  - sed -i -E "s|^#?[[:space:]]*listen_addresses[[:space:]]*=.*|listen_addresses = '*'|" /etc/postgresql/17/main/postgresql.conf
  - systemctl restart postgresql