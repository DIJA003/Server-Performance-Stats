# server-stats.sh

A Bash script that analyzes basic performance stats on any Linux server — useful as a quick, dependency-free health check when debugging server issues.

## What it reports

- Total CPU usage
- Total memory usage (used vs free, with percentage)
- Total disk usage (used vs free, with percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

**Stretch goals included:**
- OS version
- System uptime
- Load average
- Currently logged-in users
- Failed login attempts

## Requirements

- A Linux system (tested on Ubuntu/Debian)
- Standard core utils: `top`, `free`, `df`, `ps`, `awk` (present on virtually every Linux distro by default)

## Usage

```bash
git clone https://github.com/DIJA003/Server-Performance-Stats.git
cd Server-Performance-Stats
chmod +x server-stats.sh
./server-stats.sh
```

## Example output

```
--- CPU Usage ---
Total CPU Usage: 12.4%

--- Memory Usage ---
Used: 3421MB (42.10%)  Free: 4710MB

--- Disk Usage ---
Used: 18G (45%)  Free: 22G

--- Top 5 Processes by CPU ---
USER   PID  %CPU %MEM  ...

--- Top 5 Processes by Memory ---
USER   PID  %CPU %MEM  ...
```

## Notes

- CPU usage is sampled once (`top -bn1`), so it reflects a single point in time rather than a running average.
- Disk usage is reported for the root filesystem (`/`). Extend the script if you need stats for other mounted volumes.

## Project idea from
https://roadmap.sh/projects/server-stats
