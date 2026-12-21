# Task 3: Stop and re-prioritise less important processes

## Commands

```bash
top -b -n 1 | head -n 15
ps -o pid,ni,pcpu,comm -p <PID>
sudo renice -n 10 -p <PID>
kill <PID>
top -b -n 1 | head -n 15
```

## Notes

- `top -b -n 1`: one snapshot, useful for before and after comparison.
- `ps -o pid,ni,...`: shows the nice value (priority) of a process.
- `renice -n N -p PID`: changes the nice value of a running process. Higher means lower priority.
- `kill PID`: sends SIGTERM so the program can close cleanly. Avoid `kill -9` unless the program will not stop.
