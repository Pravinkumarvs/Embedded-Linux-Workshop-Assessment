# Task 5: Verification and reporting

Marks: 10

## Commands

```bash
for g in developers testers devops support hr finance sales marketing designers analysts; do
  gid=$(getent group "$g" | cut -d: -f3)
  n=$(getent passwd | awk -F: -v gid="$gid" '$4==gid' | wc -l)
  echo "$g (GID $gid): $n primary members"
done
getent passwd | grep -cE '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}:'
getent passwd dev01 sales01 ana10
sudo passwd -S dev01
mkdir -p ~/day1
for u in $(getent passwd | cut -d: -f1 | grep -E '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}$'); do echo "$u $(id -gn $u)"; done | tee ~/day1/user_report.txt
```

## Notes

- The loop counts the primary members of each group. Each should show 10.
- `getent passwd | grep -c ...`: counts the generated accounts. The expected count is 100.
- `id -gn USER`: prints the primary group of a user.
- `tee`: shows the report on screen and saves it to `~/day1/user_report.txt`.
