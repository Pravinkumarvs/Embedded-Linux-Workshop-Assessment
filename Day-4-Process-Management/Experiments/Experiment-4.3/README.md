# Experiment 4.3: Managing less important processes (Task 3)

Part of the [Day 4 experiment list](../Day4-Experiments.md).

## Commands to run

```bash
top -b -n 1 | head -n 15
ps -o pid,ni,pcpu,comm -p <PID>
sudo renice -n 10 -p <PID>
kill <PID>
top -b -n 1 | head -n 15
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D4-E4.3-01.png` (use `D4-E4.3-02.png`, `D4-E4.3-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
