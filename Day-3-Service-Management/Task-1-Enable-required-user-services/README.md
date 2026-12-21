# Task 1: Enable required user services

Marks: 20

## Commands

```bash
systemctl --user list-unit-files --type=service --no-pager
systemctl --user enable --now <service-name>.service
systemctl --user status <service-name>.service --no-pager
systemctl --user is-enabled <service-name>.service
systemctl --user is-active <service-name>.service
```

## Notes

- `--user`: works on the services of the logged-in user, not the system.
- `enable --now`: makes the service start at login and starts it now.
- Replace `<service-name>` with the service you chose.
