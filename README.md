# Automatically Rerun Failed JetBackup Queue Groups

This script checks for failed JetBackup queue groups (`status: 101`) and automatically reruns the first failed queue group it finds.

## Script

```bash
#!/bin/bash

ID=$(jetbackup5api -F listQueueGroups -D "type=1" | awk '
    /_id:/ {id=$2}
    /status: 101$/ {print id; exit}
')

if [[ -n "$ID" ]]; then
    echo "Found failed Queue Group ID: $ID"
    jetbackup5api -F rerunFailedQueueGroup -D "_id=$ID"
else
    echo "No Queue Group with status 101 found."
fi
```

## Installation

Save the script as:

```bash
/usr/src/jetbackup.sh
```

Make it executable:

```bash
chmod +x /usr/src/jetbackup.sh
```

## Cron Job

Run the script every 30 minutes:

```cron
*/30 * * * * /bin/bash /usr/src/jetbackup.sh >> /var/log/jetbackup-rerun.log 2>&1
```

To discard all output instead of logging:

```cron
*/30 * * * * /bin/bash /usr/src/jetbackup.sh >/dev/null 2>&1
```

## Verify

Check the cron job:

```bash
crontab -l
```

Monitor the log file:

```bash
tail -f /var/log/jetbackup-rerun.log
```

## Notes

* Only the first queue group with `status: 101` is rerun.
* If no failed queue groups are found, the script exits without taking any action.
* Intended for JetBackup 5 environments where failed queue groups may occasionally require manual reruns.
