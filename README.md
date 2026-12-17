# Linux Information Gathering

## Project description
This project contains a Bash script that collects system information from a Linux machine.

## What the script does
The script collects information about:

- Operating system and kernel
- CPU and RAM
- Storage devices
- Network interfaces
- Listening ports
- Running system services
- User accounts and permissions
- Available package updates
- Running processes

## Requirements
- Linux operating system
- Bash
- Standard Linux utilities

## How to run

Make the script executable:

```bash
chmod +x script.sh
```

Run the script:

```bash
./script.sh
```

Some commands may require sudo privileges.

## Screenshot

![Script execution](dump.png)
## Bonus 1 – LinPEAS

LinPEAS was executed without sudo to inspect system security and identify interesting checks.

Two checks inspired by LinPEAS have been implemented in script.sh:

### 1. SUID files
Searches the filesystem for files with the SUID permission bit enabled.

Inspired by LinPEAS source code, SUID section (find -perm -4000).

### 2. Cron jobs
Lists the current user's scheduled cron jobs and inspects system cron directories.

Inspired by LinPEAS source code, Cron jobs list section (crontab -l and ls).

Source: https://github.com/peass-ng/PEASS-ng

