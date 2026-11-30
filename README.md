# Log Archive Tool

A Bash CLI tool that compresses log directories into timestamped `.tar.gz` archives and maintains an archive history.

## Project URL
https://roadmap.sh/projects/log-archive-tool

[Log Archive Tool](PASTE-YOUR-ORIGINAL-ROADMAP-PROJECT-URL-HERE)

## Usage


```bash
chmod +x log-archive.sh
./log-archive.sh /var/log
```

## Features

- Accepts a log directory as a command-line argument.
- Validates directory existence and read permissions.
- Compresses logs into timestamped `.tar.gz` files.
- Stores archives in an `archived-logs` directory.
- Maintains archive history in `archive.log`.


