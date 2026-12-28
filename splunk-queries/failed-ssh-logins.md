Failed SSH Login Detection
File: splunk-queries/failed-ssh-logins.spl

Data Source: Linux auth.log / secure

Hypothesis: Detect repeated failed SSH login attempts from a single source IP (potential brute-force activity).

Query:

Splunk SPL
index=main sourcetype=linux_secure "Failed password"
| stats count by src_ip, user
| where count > 5
| sort -count
Possible False Positives: Users mistyping passwords repeatedly, misconfigured automated scripts, or authorized vulnerability scanners.
