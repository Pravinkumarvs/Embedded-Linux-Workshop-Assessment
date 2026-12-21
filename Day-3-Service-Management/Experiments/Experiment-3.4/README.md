# Experiment 3.4: CUPS, cron and atd (Task 4)

Part of the [Day 3 experiment list](../Day3-Experiments.md).

## Commands to run

```bash
dpkg -s cups | grep '^Status'
dpkg -s cron | grep '^Status'
dpkg -s at | grep '^Status'
systemctl status cups.service cron.service atd.service --no-pager
crontab -l
ls /etc/cron.d
sudo systemctl disable --now <service-name>.service
systemctl is-enabled cups.service cron.service atd.service
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D3-E3.4-01.png` (use `D3-E3.4-02.png`, `D3-E3.4-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
