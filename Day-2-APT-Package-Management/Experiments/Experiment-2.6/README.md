# Experiment 2.6: Version, updates, removal and final verification (Task 7)

Part of the [Day 2 experiment list](../Day2-Experiments.md).

## Commands to run

```bash
dpkg -s tree | grep -E '^(Package|Version|Status)'
apt list --upgradable 2>/dev/null | grep tree
dpkg -L tree | wc -l
dpkg -S $(command -v tree)
sudo apt remove tree
dpkg -s tree | grep '^Status'
command -v tree
ls /usr/bin/tree
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D2-E2.6-01.png` (use `D2-E2.6-02.png`, `D2-E2.6-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
