---
name: wrangler-dev
description: Manage the lifecycle of the Wrangler development server. Use this to start, stop, monitor, or check the status of the local wrangler dev process. Avoid running 'wrangler dev' manually to prevent hangs.
---

# Wrangler Dev Manager

This skill provides a controlled way to manage the `wrangler dev` process, ensuring it doesn't block the agent and handles port conflicts and logs properly.

## Commands

### Start the server
Starts the wrangler dev server in the background.
```bash
/skill:wrangler-dev start [--local|--remote]
```
*Default mode is `--local`.*

### Stop the server
Kills all running wrangler processes.
```bash
/skill:wrangler-dev stop
```

### View logs
Tails the wrangler development logs.
```bash
/skill:wrangler-dev logs
```

### Check status
Checks if a process is listening on the dev port.
```bash
/skill:wrangler-dev status
```

## Setup
Ensure the script is executable.
```bash
chmod +x .pi/skills/wrangler-dev/scripts/manage.sh
```
