SELECT username, device_id, event_time, status
FROM log_in_attempts
WHERE event_time < '09:00:00' OR event_time > '18:00:00'
ORDER BY event_time DESC;
