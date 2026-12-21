# Task 6: Additional challenges (re-run and error handling)

Marks: 5

## Commands

```bash
sudo chage -l dev01 | head -n 3
sudo wc -l /root/onboarding_credentials.txt
sudo ./create_dept_users.sh
echo "Exit status: $?"
sudo chage -l dev01 | head -n 3
sudo wc -l /root/onboarding_credentials.txt
```

## Notes

- Run the script a second time. Existing users are skipped and their passwords are not changed.
- Compare the values before and after the second run.
- `echo "Exit status: $?"`: shows the result of the script. 0 means success, 1 means a failure happened.
