# Task 1: Identify the user process using the most CPU and memory

## Commands

```bash
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pcpu | awk '$1>=1000' | head -n 5
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pmem | awk '$1>=1000' | head -n 5
top
ps -o pid,args -p <PID>
```

## Notes

- `--sort=-pcpu` and `--sort=-pmem` sort by CPU or memory, highest first.
- `awk '$1>=1000'` keeps only normal user accounts (UID 1000 and above).
- `top`: live view. Press `q` to exit.
- `ps -o pid,args -p PID`: shows the full command of one process.
