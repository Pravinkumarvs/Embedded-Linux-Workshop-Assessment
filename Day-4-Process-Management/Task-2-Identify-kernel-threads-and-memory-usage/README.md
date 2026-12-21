# Task 2: Identify kernel threads and memory usage

## Commands

```bash
ps -eo pid,ppid,comm,pcpu,pmem --sort=-pcpu | awk 'NR==1 || $2==2' | head -n 6
free -h
grep -E 'MemTotal|MemAvailable|Slab' /proc/meminfo
```

## Notes

- Kernel threads have PPID 2 (kthreadd). The awk filter keeps the header and those threads.
- `free -h`: total, used and available memory.
- Kernel threads are managed by the kernel. Do not kill them.
