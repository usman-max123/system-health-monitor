#!/bin/bash
# ============================================================
#  System Health & Resource Monitor
# ------------------------------------------------------------
#  Author  : Muhammad Usman Ghani
#  Email   : mu2355302usman@gmail.com
#  GitHub  : https://github.com/usman-max123
#  Version : 1.0.0
#  Created : 2025-01-6
#  License : MIT
#
#  A bash script for monitoring CPU, memory, disk, network,
#  and processes on Linux systems with color-coded output
#  and configurable thresholds.
# ============================================================

# Quick setup script

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

chmod +x "$SCRIPT_DIR/monitor.sh"
mkdir -p "$SCRIPT_DIR/logs"

echo "Setting up hourly cron job..."
CRON_LINE="0 * * * * $SCRIPT_DIR/monitor.sh --report >> $SCRIPT_DIR/logs/cron.log 2>&1"

# Add if not already present
( crontab -l 2>/dev/null | grep -Fq "$SCRIPT_DIR/monitor.sh" ) \
    || ( crontab -l 2>/dev/null; echo "$CRON_LINE" ) | crontab -

echo "Done. monitor.sh runs hourly. Logs in $SCRIPT_DIR/logs/"
