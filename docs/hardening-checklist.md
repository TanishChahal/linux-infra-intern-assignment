# Security Hardening Checklist

This document details the practical baseline security rules implemented during provisioning.

## Implemented Security Measures
* **Least Privilege User Management**: A dedicated non-root operational account (`infra_admin`) was generated for all server configuration tasks.
* **Network Isolation Perimeter (UFW)**: Default policy drops all inbound requests. Explicit routing paths are restricted to port 22 (SSH access) and port 80 (Web applications delivery).
* **Config Cryptography**: System runtime secrets located at `/etc/infra-demo/infra-demo.env` are restricted to `chmod 600` permissions, making them visible strictly to root execution processes.

## Intentionally Omitted Measures
* **SSH Key Enforcement**: Completely disabling password authentication for standard users was bypassed within this milestone to prevent losing shell terminal access before setting up a persistent console fallback.
