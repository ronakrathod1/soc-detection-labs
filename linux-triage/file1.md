Top IPs with failed SSH attempts:

Bash
grep "Failed password" /var/log/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr | head -n 10
Audit world-writable files in a target directory:

Bash
find /var/www -type f -perm -002 -ls
