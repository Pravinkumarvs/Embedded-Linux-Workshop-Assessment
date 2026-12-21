# Experiment 5.3: Ownership and group ownership (Task 3)

Part of the [Day 5 experiment list](../Day5-Experiments.md).

## Commands to run

```bash
find /home -xdev \( -nouser -o -nogroup \) 2>/dev/null
stat -c '%U %G %n' <file-path>
sudo chown <user> <file-path>
sudo chgrp <group> <file-path>
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D5-E5.3-01.png` (use `D5-E5.3-02.png`, `D5-E5.3-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
