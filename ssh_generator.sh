#!/bin/bash

echo 'This script will create ssh/ directory in the current directory. Do you wish to continue?'
read -p 'yes/no (default yes): ' GO
case "$GO" in
  "yes"|"")
     echo "Creating keys.."
     ;;
  "no"|"n")
    echo "Operation cancelled."
    exit 0
    ;;
  *)
    echo "Unknown action"
    exit 1
    ;;
esac

set -e

mkdir ssh

key_names=('app' 'db' 'jumphost' 'nginx')

for name in "${key_names[@]}"; do
  KEY_DIR="ssh/$name"
  mkdir "$KEY_DIR"
  ssh-keygen -N "" -f "$KEY_DIR/$name"
done

