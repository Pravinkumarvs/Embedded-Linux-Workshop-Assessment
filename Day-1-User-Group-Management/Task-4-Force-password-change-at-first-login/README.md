# Task 4: Force password change at first login

Marks: 10

## Commands

```bash
sudo chage -l dev01
sudo passwd -S dev01
```

## Notes

- `chage -l USER`: shows password aging. The last change should say the password must be changed, and the maximum age should be 90 days.
- `passwd -S USER`: shows the password status. `P` means a usable password is set.
