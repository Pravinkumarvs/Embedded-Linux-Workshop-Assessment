# Experiment 4.2: Kernel threads (Task 2)

Part of the [Day 4 experiment list](../Day4-Experiments.md).

## Commands to run

```bash
ps -eo pid,ppid,comm,pcpu,pmem --sort=-pcpu | awk 'NR==1 || $2==2' | head -n 6
free -h
grep -E 'MemTotal|MemAvailable|Slab' /proc/meminfo
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D4-E4.2-01.png` (use `D4-E4.2-02.png`, `D4-E4.2-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
