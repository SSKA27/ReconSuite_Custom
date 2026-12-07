
#!/usr/bin/env bash

# ReconSuite - Simple Network Reconnaissance Toolkit

set -uo pipefail

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
CYAN='\033[0;36m'
RESET='\033[0m'

# Check dependencies
for cmd in curl ping nmap; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo -e "${RED}[!] Missing dependency: $cmd${RESET}"
        exit 1
    fi
done

# Messages
success() { echo -e "${GREEN}[+] $1${RESET}"; }
error()   { echo -e "${RED}[-] $1${RESET}"; }

# Basic target validation
valid_target() {
    [[ "$1" =~ ^[A-Za-z0-9.-]+$ ]] &&
    [[ "$1" != .* && "$1" != *. && "$1" != *..* ]]
}

# Web Directory Checker
dir_checker() {
    local url code

    read -rp "Enter website URL: " url || return

    [[ "$url" =~ ^https?:// ]] || url="https://$url"
    url="${url%/}"

    if [[ ! "$url" =~ ^https?://[A-Za-z0-9.-]+(:[0-9]{1,5})?(/[^[:space:]]*)?$ ]]; then
        error "Invalid URL."
        return
    fi

    echo -e "\n${CYAN}Checking common directories...${RESET}"

    for page in admin login images robots.txt; do
        code=$(curl -s --connect-timeout 5 --max-time 10 \
            -o /dev/null -w "%{http_code}" "$url/$page") || code="000"

        if [[ "$code" == "200" ]]; then
            success "$url/$page (HTTP $code)"
        else
            echo "[-] $page (HTTP $code)"
        fi
    done
}

# Auto Ping Tool
auto_ping() {
    local ip

    while true; do
        read -rp "Enter IP/domain (exit to quit): " ip || break

        [[ "${ip,,}" == "exit" ]] && break

        if ! valid_target "$ip"; then
            error "Invalid target."
            continue
        fi

        echo "Pinging $ip..."
        ping -c 4 "$ip"
    done
}

# Nmap Scanner
nmap_tool() {
    local target choice

    while true; do
        read -rp "Enter target IP/domain (exit to quit): " target || break

        [[ "${target,,}" == "exit" ]] && break

        if ! valid_target "$target"; then
            error "Invalid target."
            continue
        fi

        echo
        echo "1. Fast Scan"
        echo "2. Service Version Scan"
        echo "3. OS Detection"
        echo "4. Back"

        read -rp "Choose option: " choice || break

        case "$choice" in
            1) nmap -F "$target" ;;
            2) nmap -sV "$target" ;;
            3) nmap -O "$target" ;;
            4) break ;;
            *) error "Invalid option." ;;
        esac
    done
}

# Main Menu
while true; do
    echo
    echo -e "${CYAN}========= RECON SUITE =========${RESET}"
    echo "1. Directory Checker"
    echo "2. Auto Ping Tool"
    echo "3. Nmap Scanner"
    echo "4. Run All"
    echo "5. Exit"
    echo "==============================="

    read -rp "Choose: " choice || break

    case "$choice" in
        1) dir_checker ;;
        2) auto_ping ;;
        3) nmap_tool ;;
        4) dir_checker; auto_ping; nmap_tool ;;
        5) success "Goodbye!"; exit 0 ;;
        *) error "Choose a valid option (1-5)." ;;
    esac
done
