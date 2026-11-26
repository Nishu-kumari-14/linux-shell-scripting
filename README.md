# Linux Shell Scripting and Git

This project demonstrates basic Linux command-line operations, Bash scripting, file handling, log analysis, and task scheduling using cron.

## Project Structure

```text
linux-assignment/
├── sysinfo.sh
├── log_report.sh
├── sample.log
├── README.md
└── sysinfo_YYYY-MM-DD.txt
```

## 1. System Information Script (`sysinfo.sh`)

This script displays basic system information:

- Hostname
- Current date and time
- Logged-in user
- Disk usage of the root directory (`/`)
- Memory usage
- Top 5 processes by memory consumption

It also saves the output to a file named with the current date.

### Run the script

```bash
chmod +x sysinfo.sh
./sysinfo.sh
```

### Sample output

```text
Hostname: NISHU-KUSHWAHA
Date and time: Thu Nov 26 04:00:00 UTC 2026
Logged in user: nishu-kushwaha

Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/...         ...   ...   ...   ... /

Memory usage:
               total        used        free
Mem:             ...         ...         ...

Top 5 processes by memory:
USER       PID  %CPU %MEM COMMAND
...
```

*Note: Actual system information varies depending on the machine.*

### Schedule using cron

The script can be scheduled to run automatically every hour.

Open the crontab editor:

```bash
crontab -e
```

Add this line:

```cron
0 * * * * /absolute/path/to/linux-assignment/sysinfo.sh
```

This runs the script at minute 0 of every hour.

## 2. Log Analysis Script (`log_report.sh`)

This script accepts a log file as a command-line argument and generates a report containing:

- Total number of requests
- Number of HTTP 404 errors
- Top 3 IP addresses by request count

### Run the script

```bash
chmod +x log_report.sh
./log_report.sh sample.log
```

### Sample output

```text
Total requests: 12
404 errors: 3
Top 3 IP addresses:
      4 192.168.1.10
      4 10.0.0.5
      2 192.168.1.11
```

### Error handling

If no filename is provided:

```bash
./log_report.sh
```

Output:

```text
Usage: ./log_report.sh <logfile>
```

If the specified file does not exist:

```bash
./log_report.sh abc.log
```

Output:

```text
File abc.log not found
```

## Technologies and Linux Commands Used

- Bash scripting
- Linux command-line utilities: `hostname`, `date`, `whoami`, `df`, `free`, `ps`
- Text processing: `grep`, `awk`, `sort`, `uniq`, `head`, `wc`
- File permissions: `chmod`
- Output redirection and pipes
- Task scheduling: `cron`
- Version control: Git and GitHub

## Learning Outcomes

- Writing and executing Bash scripts
- Passing command-line arguments to scripts
- Validating user input and files
- Processing and analyzing log files
- Managing file permissions
- Automating recurring tasks using cron
- Sharing projects using Git and GitHub
