# Task 5: Final verification

Marks: 10

## Commands

```bash
mkdir -p ~/day3
systemctl --failed --no-pager | tee ~/day3/failed_services.txt
systemctl list-units --type=service --state=running --no-pager | tee ~/day3/running_services.txt
systemctl list-unit-files --type=service --no-pager | tee ~/day3/system_unit_files.txt
systemctl --user list-units --type=service --no-pager | tee ~/day3/user_services.txt
sudo ss -tulnp | tee ~/day3/listening_sockets.txt
ls -l ~/day3
```

## Notes

- `tee FILE`: shows the output and saves it to FILE.
- `systemctl --failed`: lists services that have failed.
