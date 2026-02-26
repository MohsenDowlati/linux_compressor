# Compressor

Simple Bash script to compress a directory into a timestamped `.tar.gz` archive.

## Requirements

- Bash
- `tar`

## Script

- File: `compressor.sh`
- Usage:

```bash
./compressor.sh [OPTIONS] <directory>
```

### Options

- `-c`, `--copy`: create a new archive and keep previous archives.
- `-h`, `--help`: show help.

### Behavior

- Archive format: `<directory_name>_YYYY-MM-DD_HH-MM-SS.tar.gz`
- Without `--copy`, the script removes old archives matching `<directory_name>_*.tar.gz` in the current working directory before creating a new one.
- Archive output is created in the current working directory.

## Examples

Create a fresh archive and remove older ones with the same base name:

```bash
./compressor.sh /home/user/mydata
```

Create a new archive and keep old ones:

```bash
./compressor.sh --copy /home/user/mydata
```

## Run as a Cron Job

Use absolute paths in cron.

Open crontab:

```bash
crontab -e
```

Example: run every day at 2:30 AM, store archives in `/var/backups/compressor`, and append logs:

```cron
30 2 * * * cd /var/backups/compressor && /usr/bin/bash /path/to/compressor.sh --copy /home/user/mydata >> /var/log/compressor.log 2>&1
```

Example: run every Sunday at 1:00 AM and keep only the latest archive:

```cron
0 1 * * 0 cd /var/backups/compressor && /usr/bin/bash /path/to/compressor.sh /home/user/mydata >> /var/log/compressor.log 2>&1
```

Verify cron registration:

```bash
crontab -l
```

# This Shit Developed By MOHSEN
