# Task 2: Disable unnecessary services

Marks: 25

## Commands

```bash
systemctl list-unit-files --type=service --no-pager
systemctl list-unit-files --type=service --state=enabled --no-pager
systemctl list-dependencies --reverse <service-name>.service
sudo systemctl disable --now <service-name>.service
systemctl is-enabled <service-name>.service
systemctl is-active <service-name>.service
```

## Notes

- Check `list-dependencies --reverse` first to see whether other services need the service.
- `disable --now`: stops the service from starting at boot and stops it now.
- Do not disable SSH, networking, login or storage services.
