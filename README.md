# Linux Infrastructure Intern - Assignment

This repository contains the Server Provisioning, Automation, and Basic Hardening Mini Lab.

## Demo Video
**Watch the full validation and reboot survival demo here:** https://youtu.be/uYySG07XGiQ

## Setup Instructions
To replicate this environment on a fresh Ubuntu 22.04 LTS local Virtual Machine:
1. Clone this repository: `git clone https://github.com/TanishChahal/linux-infra-intern-assignment.git`
2. Navigate to the directory: `cd linux-infra-intern-assignment`
3. Execute the idempotent provisioning script: `sudo ./scripts/provision.sh`
4. Run the validation engine to verify service health: `sudo ./scripts/validate.sh`

## Project Structure
* `scripts/` - Contains the provisioning, validation, and maintenance automation scripts.
* `systemd/` - Contains the custom service and periodic maintenance timer configurations.
* `config/` - Contains the environment variables for the demo service.
* `docs/` - Contains the security hardening checklist.
* `evidence/` - Contains screenshot milestones and validation logs.

## AI Assistance Notes
### Where AI Was Utilized:
* **Boilerplate Scaffolding**: Utilized an LLM to generate standard, syntactic systemd unit configuration models (`infra-demo.service` and `infra-maintenance.timer`).
* **Script Structuring**: Used AI assistance to implement safe Bash automation architecture patterns, specifically using `set -e` error catch routines and idempotency logic.

### Manual Engineering Verification Performed:
* **Idempotency Sanity Check**: Manually executed `provision.sh` twice consecutively to guarantee no duplicate parameters or user accounts were created.
* **Validation Review**: Manually checked that the networking hooks bound to local infrastructure allocations and reviewed console outputs to verify clean system initialization.
