#!/bin/bash
# create_dept_users.sh - department groups and user accounts (run with sudo)

if [[ $EUID -ne 0 ]]; then
    echo "Error: run as root (use sudo)." >&2
    exit 1
fi

CRED_FILE=/root/onboarding_credentials.txt
DEPTS=(developers testers devops support hr finance sales marketing designers analysts)
PREFIXES=(dev test ops sup hr fin sales mkt des ana)
created=0; skipped=0; failed=0

umask 077
touch "$CRED_FILE"
chmod 600 "$CRED_FILE"

for i in "${!DEPTS[@]}"; do
    grp="${DEPTS[$i]}"
    pre="${PREFIXES[$i]}"

    if getent group "$grp" > /dev/null; then
        echo "[SKIP] group exists: $grp"
    elif groupadd "$grp"; then
        echo "[OK]   group created: $grp"
    else
        echo "[FAIL] group not created: $grp" >&2
        failed=$((failed+1))
        continue
    fi

    for n in $(seq -w 1 10); do
        user="${pre}${n}"
        if id "$user" > /dev/null 2>&1; then
            echo "[SKIP] user exists: $user"
            skipped=$((skipped+1))
            continue
        fi
        pass=$(openssl rand -base64 12)
        if useradd -m -s /bin/bash -g "$grp" "$user" \
           && echo "$user:$pass" | chpasswd \
           && chage -d 0 "$user" \
           && chage -M 90 "$user"; then
            echo "$user:$pass" >> "$CRED_FILE"
            echo "[OK]   user created: $user"
            created=$((created+1))
        else
            echo "[FAIL] user not configured: $user" >&2
            userdel -r "$user" > /dev/null 2>&1
            failed=$((failed+1))
        fi
        unset pass
    done
done

echo "Summary: created=$created skipped=$skipped failed=$failed"
[[ $failed -eq 0 ]] || exit 1
