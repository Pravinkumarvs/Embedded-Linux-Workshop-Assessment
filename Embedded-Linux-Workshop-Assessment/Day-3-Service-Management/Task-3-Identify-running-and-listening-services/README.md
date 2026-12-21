# Task 3: Identify running and listening services


## Commands

```bash
sudo ss -tulnp
```

## Notes

- `ss -tulnp`: lists listening TCP and UDP ports with the process using each port.
- `sudo` is needed to see processes that belong to other users.
