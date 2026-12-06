check_cpu() {
    echo -e "\n${BLUE}=== CPU ===${NC}"
    hr

    local cores
    cores=$(nproc)
    local load
    load=$(awk '{print $1}' /proc/loadavg)
    local usage
    usage=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}' | cut -d. -f1)

    echo "Cores     : $cores"
    echo "Load Avg  : $load"
    local col
    col=$(color_for "$usage" "$CPU_WARN" "$CPU_CRIT")
    echo -e "CPU Usage : ${col}${usage}%${NC}"

    log "CPU: usage=${usage}% load=${load} cores=${cores}"
}
