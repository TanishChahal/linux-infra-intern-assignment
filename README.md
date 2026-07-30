# Automated Linux Infrastructure Engine

An idempotent server provisioning, automation, and basic hardening engine designed to safely stand up a production-ready Nginx web environment on a bare Ubuntu 22.04 LTS system.

### Demo Video
Watch the full validation and reboot survival demo here: https://youtu.be/uYySG07XGiQ

## Setup Instructions
To replicate this environment on a fresh Ubuntu 22.04 LTS local Virtual Machine:

1. Clone this repository: 
   ```bash
   git clone [https://github.com/TanishChahal/ubuntu-nginx-provisioner.git](https://github.com/TanishChahal/ubuntu-nginx-provisioner.git)
   ```
2. Navigate to the directory: 
   ```bash
   cd ubuntu-nginx-provisioner
   ```
3. Execute the idempotent provisioning script: 
   ```bash
   sudo ./scripts/provision.sh
   ```
4. Run the validation engine to verify service health: 
   ```bash
   sudo ./scripts/validate.sh
   ```

## Project Structure
*   `scripts/` - Contains the provisioning, validation, and maintenance automation scripts.
*   `systemd/` - Contains the custom service and periodic maintenance timer configurations.
*   `config/` - Contains the environment variables for the demo service.
*   `docs/` - Contains the security hardening checklist.
*   `evidence/` - Contains screenshot milestones and validation logs.

## AI Assistance & Engineering Notes

**Where LLMs Were Utilized:**
*   **Boilerplate Scaffolding:** Generated standard, syntactic systemd unit configuration models (`infra-demo.service` and `infra-maintenance.timer`).
*   **Script Structuring:** Assisted in implementing safe Bash automation architecture patterns, specifically `set -e` error catch routines and idempotency logic blocks.

**Manual Engineering & Verification Performed:**
*   **Idempotency Sanity Check:** Manually executed `provision.sh` consecutively to guarantee no duplicate parameters, system states, or user accounts were created on secondary runs.
*   **Validation Review:** Manually verified that networking hooks bound correctly to local infrastructure allocations and reviewed console outputs to confirm clean system initialization.
