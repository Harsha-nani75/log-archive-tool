#!/bin/bash
# log-archive.sh
# Tool to compress and archive logs on a set schedule

# Exit immediately if a command exits with non-zero
set -e

# Usage message
usage() {
  echo "Usage: $0 <log-directory>"
  exit 1
}

# Check if log directory argument is provided
if [ $# -ne 1 ]; then
  usage
fi

LOG_DIR=$1

# Verify the log directory exists
if [ ! -d "$LOG_DIR" ]; then
  echo "Error: Directory '$LOG_DIR' does not exist."
  exit 1
fi

# Create archive directory if not exists
ARCHIVE_DIR="./log_archives"
mkdir -p "$ARCHIVE_DIR"

# Timestamp for file naming
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Archive filename
ARCHIVE_FILE="logs_archive_${TIMESTAMP}.tar.gz"

# Compress logs
tar -czf "$ARCHIVE_DIR/$ARCHIVE_FILE" -C "$LOG_DIR" .

# Log the archive action
LOG_FILE="$ARCHIVE_DIR/archive_log.txt"
echo "$(date '+%Y-%m-%d %H:%M:%S') - Archived logs from $LOG_DIR into $ARCHIVE_FILE" >> "$LOG_FILE"

# Success message
echo "✅ Logs from '$LOG_DIR' archived successfully into '$ARCHIVE_DIR/$ARCHIVE_FILE'"
echo "📄 Archive record saved in $LOG_FILE"