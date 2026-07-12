---
name: vm-networking
description: Manage and diagnose network connectivity between the Multipass VM and the host machine. Helps in setting up port forwarding for web services.
---

# VM Networking Manager

This skill helps you identify the VM's IP address, see what ports are listening, and provides the exact SSH command needed to tunnel a port from the host to this VM.

## Commands

### Check status
Shows the VM's IP address and a list of currently listening TCP ports, categorized by whether they are accessible from the network or only locally.
```bash
/skill:vm-networking status
```

### Suggest port forwarding
Generates the SSH tunnel command to run on your **host machine** to access a specific port running inside this VM.
```bash
/skill:vm-networking suggest-forward <port>
```

## Usage Example

1. Run `/skill:vm-networking status` to see if your web server (e.g., on port 3000) is running.
2. If it is, run `/skill:vm-networking suggest-forward 3000`.
3. Copy the outputted command and run it in a terminal **on your host machine**.
