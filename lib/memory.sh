check_memory() {
    echo -e "\n${BLUE}=== MEMORY ===${NC}"
    hr

    free -h
    local used
    used=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
    local col
    col=$(color_for "$used" "$MEM_WARN" "$MEM_CRIT")
    echo -e "Used      : ${col}${used}%${NC}"

    log "MEMORY: used=${used}%"
}
