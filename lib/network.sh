check_network() {
    echo -e "\n${BLUE}=== NETWORK ===${NC}"
    hr

    echo "Interfaces:"
    ip -brief a 2>/dev/null || ifconfig -a

    echo -e "\nListening ports:"
    ss -tuln 2>/dev/null | head -10 || netstat -tuln | head -10

    log "NETWORK: checked"
}
