#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$repo_root"

command -v ansible-playbook >/dev/null 2>&1 || {
  echo "ansible-playbook is required" >&2
  exit 1
}

ansible-playbook --syntax-check playbooks/site.yml
ansible-playbook --syntax-check playbooks/verify.yml
ansible-playbook --syntax-check playbooks/backup.yml
ansible-playbook --syntax-check playbooks/rollback.yml
