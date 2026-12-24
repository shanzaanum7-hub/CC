# Disaster Recovery Runbook

## Overview
This runbook details standard operating procedures for taking backups, handling compute outages, and restoring services.

## Recovery Targets
- Target RTO: <= 3 minutes (Infrastructure rebuild + restore)
- Target RPO: <= 1 hour (Determined by backup execution schedule)

## Standard Operating Procedures
1. Taking a Backup:
   ./scripts/backup.sh

2. Rebuilding Compute Post-Disaster:
   ./scripts/rebuild.sh

3. Restoring Application State:
   ./scripts/restore.sh

4. Validating Service Health:
   curl http://<GATEWAY_PUBLIC_IP>/health
