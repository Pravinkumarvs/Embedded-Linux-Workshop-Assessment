# Experiment 3.5: Final verification and saved output (Task 5)

Part of the [Day 3 experiment list](../Day3-Experiments.md).

## Commands to run

```bash
mkdir -p ~/day3
systemctl --failed --no-pager | tee ~/day3/failed_services.txt
systemctl list-units --type=service --state=running --no-pager | tee ~/day3/running_services.txt
systemctl list-unit-files --type=service --no-pager | tee ~/day3/system_unit_files.txt
systemctl --user list-units --type=service --no-pager | tee ~/day3/user_services.txt
sudo ss -tulnp | tee ~/day3/listening_sockets.txt
ls -l ~/day3
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D3-E3.5-01.png` (use `D3-E3.5-02.png`, `D3-E3.5-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
