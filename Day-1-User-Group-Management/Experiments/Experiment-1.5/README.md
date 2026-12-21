# Experiment 1.5: Verification and reporting (Task 5)

Part of the [Day 1 experiment list](../Day1-Experiments.md).

## Commands to run

```bash
for g in developers testers devops support hr finance sales marketing designers analysts; do ... done
getent passwd | grep -cE '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}:'
getent passwd dev01 sales01 ana10
mkdir -p ~/day1
for u in ...; do echo "$u $(id -gn $u)"; done | tee ~/day1/user_report.txt
```

## Screenshot

- Folder: `Screenshots/` (this folder only)
- Capture: the terminal after the last command above has finished, with the prompt, the commands and their output visible.
- Name: `D1-E1.5-01.png` (use `D1-E1.5-02.png`, `D1-E1.5-03.png` if more are needed).
- Source: only genuine screenshots from the Ubuntu laptop or VM where the command was run.

## Status

Pending - screenshot not yet provided
