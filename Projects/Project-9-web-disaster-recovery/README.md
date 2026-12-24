# Project 9: Web Infrastructure Disaster Recovery and Restore Validation

## Overview
This project provisions an automated, recoverable Nginx web infrastructure on AWS using Terraform and Ansible. It backs up application content and configuration with SHA-256 integrity verification to a private, versioned Amazon S3 bucket, validates disaster recovery against documented RTO and RPO targets, and cleans up all cloud resources safely.

## Architecture
- **VPC & Subnets:** Isolated network with routing across availability zones.
- **Gateway Node:** Nginx reverse proxy load balancing traffic to backend instances.
- **Backend Nodes:** Two EC2 instances running Nginx with versioned application content.
- **Backup Storage:** Private, versioned S3 bucket with server-side encryption (AES256) and blocked public access.
- **Automation:** Bash orchestration scripts with strict error trapping (`set -euo pipefail`) and idempotent Ansible playbooks.

## Directory Structure
- `terraform/`: Infrastructure as Code modules (network, gateway, backends, backup_bucket).
- `ansible/`: Configuration management, deployment, backup, and restore roles.
- `scripts/`: Orchestration scripts (`backup.sh`, `rebuild.sh`, `restore.sh`).
- `backups/`: Local backup metadata and sample manifests.
- `screenshots/`: Evidence artifacts for submission.
- `docs/`: Operational runbook and recovery procedures.
- `report/`: Comprehensive technical disaster recovery report.
