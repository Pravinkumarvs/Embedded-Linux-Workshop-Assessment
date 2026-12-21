# Experiment 3.1: User-level services (Task 1)

Part of the [Day 3 experiment list](../Day3-Experiments.md).

## Commands to run

```bash
systemctl --user list-unit-files --type=service --no-pager
systemctl --user enable --now <service-name>.service
systemctl --user status <service-name>.service --no-pager
systemctl --user is-enabled <service-name>.service
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D3-E3.1-01.png` (use `D3-E3.1-02.png`, `D3-E3.1-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
