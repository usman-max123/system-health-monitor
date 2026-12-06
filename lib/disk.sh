check_disk() {
    echo -e "\n${BLUE}=== DISK ===${NC}"
    hr

    df -h --output=source,size,used,avail,pcent,target | grep -vE 'tmpfs|udev'

    # Check root partition only for warning
    local pct
    pct=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
    local col
    col=$(color_for "$pct" "$DISK_WARN" "$DISK_CRIT")
    echo -e "Root used : ${col}${pct}%${NC}"

    log "DISK: root_used=${pct}%"
}
