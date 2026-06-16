#!/bin/bash
mkdir -p /var/log/infra-demo
echo "[$(date)] Baseline health snapshot: Disk Usage at $(df -h / | awk 'NR==2 {print $5}')" >> /var/log/infra-demo/maintenance.log
