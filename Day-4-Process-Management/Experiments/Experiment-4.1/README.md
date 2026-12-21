# Experiment 4.1: User process using most CPU and memory (Task 1)

Part of the [Day 4 experiment list](../Day4-Experiments.md).

## Commands to run

```bash
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pcpu | awk '$1>=1000' | head -n 5
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pmem | awk '$1>=1000' | head -n 5
top
ps -o pid,args -p <PID>
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D4-E4.1-01.png` (use `D4-E4.1-02.png`, `D4-E4.1-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
