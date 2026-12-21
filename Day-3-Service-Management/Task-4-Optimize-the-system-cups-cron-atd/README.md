# Task 4: Optimize the system (cups, cron, atd)

Marks: 20

## Commands

```bash
dpkg -s cups | grep '^Status'
dpkg -s cron | grep '^Status'
dpkg -s at | grep '^Status'
systemctl status cups.service cron.service atd.service --no-pager
systemctl is-enabled cups.service cron.service atd.service
crontab -l
ls /etc/cron.d
sudo systemctl disable --now <service-name>.service
systemctl is-enabled <service-name>.service
```

## Notes

- The package for atd is named `at`.
- Keep cron if any scheduled job is listed by `crontab -l` or in `/etc/cron.d`.
- If `cups.socket` or `cups.path` is active after disabling CUPS, disable them too.
