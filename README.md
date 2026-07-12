# Pi Agent Environment Config

This repository contains the custom skills, scripts, and environment configurations developed for this coding agent environment.

## Contents

- `/skills`: Custom skills (e.g., `vm-networking`, `wrangler-dev`) that extend the agent's capabilities.
- `restore.sh`: A script to quickly re-install these skills into a new VM.

## How to Restore

If you are in a fresh environment and want to restore these capabilities:

1. **Clone this repository** (or copy the files into a directory).
2. **Run the restore script**:
   ```bash
   chmod +x restore.sh
   ./restore.sh
   ```

## Version History

- **2026-07-12**: Initial setup. Added `vm-networking` (SSH tunneling and status) and improved `wrangler-dev`.
