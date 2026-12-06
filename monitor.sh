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

# --- Resolve script location (works from anywhere) ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- Load config ---
CONFIG_FILE="$SCRIPT_DIR/config/thresholds.conf"
if [[ -f "$CONFIG_FILE" ]]; then
    source "$CONFIG_FILE"
else
    echo "ERROR: config file missing: $CONFIG_FILE"; exit 1
fi

# --- Load libraries ---
source "$SCRIPT_DIR/lib/colors.sh"
source "$SCRIPT_DIR/lib/utils.sh"
source "$SCRIPT_DIR/lib/cpu.sh"
source "$SCRIPT_DIR/lib/memory.sh"
source "$SCRIPT_DIR/lib/disk.sh"
source "$SCRIPT_DIR/lib/network.sh"
source "$SCRIPT_DIR/lib/processes.sh"
source "$SCRIPT_DIR/lib/system.sh"

# --- Setup logs ---
LOG_DIR="$SCRIPT_DIR/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/health_$(date +%Y%m%d).log"

VERSION="1.0.0"
AUTHOR="Muhammad Usman Ghani"
GITHUB="https://github.com/usman-max123"

# --- Menu loop ---
main_menu() {
    while true; do
        echo -e "\n${BLUE}╔══════════════════════════════════════╗${NC}"
        echo -e "${BLUE}║   SYSTEM HEALTH & RESOURCE MONITOR   ║${NC}"
        echo -e "${BLUE}╚══════════════════════════════════════╝${NC}"
        echo "  1) Full Report"
        echo "  2) CPU"
        echo "  3) Memory"
        echo "  4) Disk"
        echo "  5) Network"
        echo "  6) Processes"
        echo "  7) System Info"
        echo "  0) Exit"
        read -rp "  Choice [0-7]: " choice

        case $choice in
            1) check_cpu; check_memory; check_disk;
               check_network; check_processes; check_system_info ;;
            2) check_cpu ;;
            3) check_memory ;;
            4) check_disk ;;
            5) check_network ;;
            6) check_processes ;;
            7) check_system_info ;;
            0) echo "Goodbye!"; exit 0 ;;
            *) 
               echo -e "${RED}Invalid choice: $choice. Please enter 0-7.${NC}" 
               sleep 1
               ;;
        esac
    done
}

case "${1:-}" in
    --version|-v)
        echo "System Health Monitor v$VERSION"
        echo "Author : $AUTHOR"
        echo "Source : $GITHUB"
        exit 0
        ;;
    --help|-h)
        echo "Usage: $0 [--report|--version|--help]"
        echo
        echo "  --report    Run one-shot full report (cron friendly)"
        echo "  --version   Show version and author"
        echo "  --help      Show this help"
        exit 0
        ;;
    --report)
        # ... existing report code
        ;;
    *)
        main_menu
        ;;
esac



# --- Support CLI flags ---
case "${1:-}" in
    --version|-v)
        echo "System Health Monitor v$VERSION"
        echo "Author : $AUTHOR"
        echo "Source : $GITHUB"
        exit 0
        ;;
    --report)
        check_cpu
        check_memory
        check_disk
        check_network
        check_processes
        check_system_info
        exit 0
        ;;
    --help|-h)
        echo "Usage: $0 [--report|--version|--help]"
        exit 0
        ;;
    *)
        # This is the default if NO arguments are passed.
        # It will run the menu.
        main_menu 
        ;;
esac
