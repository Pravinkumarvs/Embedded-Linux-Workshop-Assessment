# Task 3: Automatic password generation

Marks: 15

## Commands

```bash
sudo ls -l /root/onboarding_credentials.txt
sudo wc -l /root/onboarding_credentials.txt
ls -l /root/onboarding_credentials.txt
```

## Notes

- The script creates the passwords with `openssl rand -base64 12` and saves them in `/root/onboarding_credentials.txt`.
- `ls -l` with sudo shows the owner and mode (should be `-rw-------`). Without sudo, the last command should give Permission denied.
- Do not print the file contents.
