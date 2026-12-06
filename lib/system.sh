check_system_info() {
    echo -e "\n${BLUE}=== SYSTEM INFO ===${NC}"
    hr

    echo "Hostname : $(hostname)"
    echo "Kernel   : $(uname -r)"
    echo "Uptime   : $(uptime -p 2>/dev/null || uptime)"
    echo "Users    : $(who | wc -l) logged in"

    log "SYSTEM: host=$(hostname) kernel=$(uname -r)"
}
