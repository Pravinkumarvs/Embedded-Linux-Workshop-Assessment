# Experiment 3.2: System services: disable unnecessary ones (Task 2)

Part of the [Day 3 experiment list](../Day3-Experiments.md).

## Commands to run

```bash
systemctl list-unit-files --type=service --no-pager
systemctl list-dependencies --reverse <service-name>.service
sudo systemctl disable --now <service-name>.service
systemctl is-enabled <service-name>.service
systemctl is-active <service-name>.service
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D3-E3.2-01.png` (use `D3-E3.2-02.png`, `D3-E3.2-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
