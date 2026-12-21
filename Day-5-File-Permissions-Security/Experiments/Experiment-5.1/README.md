# Experiment 5.1: Finding insecure files under /home (Task 1)

Part of the [Day 5 experiment list](../Day5-Experiments.md).

## Commands to run

```bash
find /home -xdev -type f -perm -0002 2>/dev/null
find /home -xdev -perm 777 2>/dev/null
find /home -xdev -perm -0020 2>/dev/null
find /home -xdev -type f \( -name 'id_*' -o -name '*.key' -o -name '*.pem' \) -perm -0004 2>/dev/null
ls -ld /home/*
stat -c '%A %U %G %n' <file-path>
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D5-E5.1-01.png` (use `D5-E5.1-02.png`, `D5-E5.1-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
