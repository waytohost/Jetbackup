# JetBackup Failed Queue Group Auto-Rerun

Automatically detects JetBackup queue groups with `status: 101` and reruns them.

## Installation

Download the script:

```bash
curl -fsSL https://raw.githubusercontent.com/waytohost/Jetbackup/main/jetbackup.sh -o /usr/src/jetbackup.sh
chmod +x /usr/src/jetbackup.sh
```

## Run Manually

```bash
bash /usr/src/jetbackup.sh
```

## Cron Job (Every 30 Minutes)

```cron
*/30 * * * * /bin/bash /usr/src/jetbackup.sh >> /var/log/jetbackup-rerun.log 2>&1
```

## To discard all output instead of logging:


```cron
*/30 * * * * /bin/bash /usr/src/jetbackup.sh >/dev/null 2>&1
```

## Verify

View logs:

```bash
tail -f /var/log/jetbackup-rerun.log
```

## What It Does

1. Checks JetBackup queue groups (`type=1`).
2. Searches for queue groups with `status: 101`.
3. Automatically reruns the first failed queue group found.
4. Exits silently if no failed queue groups exist.
