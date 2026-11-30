
#!/bin/bash

# 1. Get directory from user
LOG_DIR="$1"

# 2. Validate input
if [ -z "$LOG_DIR" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist!"
    exit 1
fi

if [ ! -r "$LOG_DIR" ]; then
    echo "Error: Cannot read directory!"
    exit 1
fi

# 3. Get project location
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 4. Create archive directory
ARCHIVE_DIR="$SCRIPT_DIR/archived-logs"
mkdir -p "$ARCHIVE_DIR"

# 5. Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# 6. Create archive filename
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$ARCHIVE_DIR/$ARCHIVE_NAME"

# 7. Compress log directory
if tar -czf "$ARCHIVE_PATH" -C "$LOG_DIR" .; then

    echo "Archive created successfully!"

    # 8. Record archive history
    LOG_FILE="$SCRIPT_DIR/archive.log"

    echo "$(date '+%Y-%m-%d %H:%M:%S') - Successfully archived $LOG_DIR to $ARCHIVE_PATH" >> "$LOG_FILE"

    echo "Archive location: $ARCHIVE_PATH"

else
    echo "Error: Archive creation failed!"
    exit 1
fi

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"

echo "Archive name: $ARCHIVE_NAME"
