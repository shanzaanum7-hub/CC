#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "============================================================"
echo " [DISASTER SIMULATION] Destroying Compute Tier (Gateway + Backends)"
echo "============================================================"
REBUILD_START=$(date +%s)
echo "REBUILD_START_TIME=${REBUILD_START}" > "$ROOT_DIR/backups/rto_tracker.env"

cd "$ROOT_DIR/terraform"

# Destroy only compute modules, leaving VPC and S3 storage intact
terraform destroy \
  -target=module.gateway \
  -target=module.backends \
  -auto-approve

echo "------------------------------------------------------------"
echo " [REBUILD] Recreating Compute Tier via Terraform"
echo "------------------------------------------------------------"
terraform apply -auto-approve

echo "------------------------------------------------------------"
echo " [INVENTORY] Updating Ansible Inventory with new IP addresses"
echo "------------------------------------------------------------"
GATEWAY_IP=$(terraform output -raw gateway_public_ip)
BACKEND_A_PUB=$(terraform output -raw backend_a_public_ip)
BACKEND_B_PUB=$(terraform output -raw backend_b_public_ip)
BACKEND_A_PRIV=$(terraform output -raw backend_a_private_ip)
BACKEND_B_PRIV=$(terraform output -raw backend_b_private_ip)
BUCKET_NAME=$(terraform output -raw backup_bucket_name)

cat <<EOF > "$ROOT_DIR/ansible/inventory.ini"
[gateway]
gateway_node ansible_host=${GATEWAY_IP}

[backends]
backend_a ansible_host=${BACKEND_A_PUB} private_ip=${BACKEND_A_PRIV}
backend_b ansible_host=${BACKEND_B_PUB} private_ip=${BACKEND_B_PRIV}

[all:vars]
ansible_python_interpreter=/usr/bin/python3
backup_bucket_name=${BUCKET_NAME}
app_version=v1.0.0
EOF

echo "Waiting 30 seconds for SSH on new instances..."
sleep 30

cd "$ROOT_DIR/ansible"
ansible-playbook -i inventory.ini site.yml

echo "============================================================"
echo " [REBUILD COMPLETE] Infrastructure recreated."
echo "============================================================"
