#!/usr/bin/env bash
# recon_all.sh - directory checker, auto ping, nmap port scan in one file
set -uo pipefail

dir_checker() {
  read -rp "Enter Website URL (e.g., http://testphp.vulnweb.com): " url
  for page in admin login images robots.txt; do
    code=$(curl -s -o /dev/null -w "%{http_code}" "https://$url/$page")
    if [ "$code" -eq 200 ]; then
      echo "[FOUND]     $url/$page (Code: $code)"
    else
      echo "[NOT FOUND] $url/$page (Code: $code)"
    fi
  done
}

auto_ping() {
  while true; do
    echo " -------------------"
    echo " Auto Ping Tool"
    echo " -------------------"
    read -rp "ENTER THE IP OR DOMAIN TYPE EXIT TO QUIT: " ip

    if [[ $ip == "exit" ]]; then          # fixed: spaces + [[ ]]
      echo "Exiting the Auto Ping Tool..."
      break
    fi                                    # fixed: fi now before else
    echo "Pinging $ip..."
    ping -c 4 "$ip"
  done
}

nmap_tool() {
  while true; do
    echo "nmap scanning initiated"
    read -rp "Enter Target IP (type 'exit' to stop): " target

    if [ "$target" == "exit" ]; then
      echo "Nmap Tool Closed!"
      break
    fi

    echo "1. Fast Scan (Top 100 Ports)"
    echo "2. Service Version Scan"
    echo "3. OS Scan"
    read -rp "Choose option : " choice

    case $choice in                       # fixed: -eq dies on non-numeric
      1) nmap -F "$target" ;;
      2) nmap -sV "$target" ;;
      3) nmap -O "$target" ;;
      *) echo "Wrong option! Enter 1, 2, 3." ;;
    esac
  done
}

while true; do
  echo "========= RECON SUITE ========="
  echo "1. Directory Checker"
  echo "2. Auto Ping Tool"
  echo "3. Nmap Port Scan"
  echo "4. Run all three"
  echo "5. Exit"
  read -rp "Choose: " m

  case $m in
    1) dir_checker ;;
    2) auto_ping ;;
    3) nmap_tool ;;
    4) dir_checker; auto_ping; nmap_tool ;;
    5) echo "Bye."; break ;;
    *) echo "Wrong option! Enter 1-5." ;;
  esac
done
