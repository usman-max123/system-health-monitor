# Log a message to the log file
log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $*"
    echo "$msg" >> "$LOG_FILE"
}

# Print warning in yellow + log
warn() {
    echo -e "${YELLOW}[WARN] $*${NC}"
    log "WARN: $*"
}

# Print error in red + log
err() {
    echo -e "${RED}[ERROR] $*${NC}"
    log "ERROR: $*"
}

# Horizontal rule
hr() {
    echo "────────────────────────────────────────"
}

# Return color code based on value vs thresholds
# Usage: color_for VALUE WARN CRIT
color_for() {
    local v=$1 w=$2 c=$3
    if (( $(echo "$v >= $c" | bc -l) )); then
        echo -e "$RED"
    elif (( $(echo "$v >= $w" | bc -l) )); then
        echo -e "$YELLOW"
    else
        echo -e "$GREEN"
    fi
}
