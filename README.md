# Server Stats

A simple Bash script that shows basic performance stats for a Linux server.

## What it shows

- Total CPU usage
- Memory usage (total, used, free, available and percentages)
- Disk usage of the root filesystem (size, used, available and percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

## Usage

```bash
chmod +x server-stats.sh
./server-stats.sh
```

## Tools used

`top`, `free`, `df`, `ps`, `grep`, `tr`, `cut`, `head` and `tail`.

## Notes

- Used and free memory do not add up to 100% because Linux uses some RAM as cache.
- CPU usage is a single snapshot, so it changes between runs.

Project idea: https://roadmap.sh/projects/server-stats
