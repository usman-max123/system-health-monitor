check_processes() {
    echo -e "\n${BLUE}=== TOP PROCESSES ===${NC}"
    hr

    echo "By CPU:"
    ps aux --sort=-%cpu | head -6 | awk '{printf "%-8s %-6s %-6s %s\n",$1,$3,$4,$11}'

    echo -e "\nBy Memory:"
    ps aux --sort=-%mem | head -6 | awk '{printf "%-8s %-6s %-6s %s\n",$1,$3,$4,$11}'

    local zombies
    zombies=$(ps aux | awk '$8 ~ /Z/ {count++} END {print count+0}')
    echo -e "\nZombie processes: $zombies"

    log "PROCESSES: zombies=$zombies"
}
