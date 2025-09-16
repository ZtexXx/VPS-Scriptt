#!/bin/bash
set -euo pipefail

# -------------------------
# Color Definitions
# -------------------------
RED='\e[31m'
GREEN='\e[32m'
YELLOW='\e[33m'
BLUE='\e[34m'
CYAN='\e[36m'
RESET='\e[0m'

# -------------------------
# Display Animated Logo
# -------------------------
animate_logo() {
  clear
  local logo=(
    "███████╗░█████╗░████████╗███████╗██╗░░██╗"
    "╚════██║██╔══██╗╚══██╔══╝██╔════╝╚██╗██╔╝"
    "░░███╔═╝███████║░░░██║░░░█████╗░░░╚███╔╝░"
    "██╔══╝░░██╔══██║░░░██║░░░██╔══╝░░░██╔██╗░"
    "███████╗██║░░██║░░░██║░░░███████╗██╔╝╚██╗"
    "╚══════╝╚═╝░░╚═╝░░░╚═╝░░░╚══════╝╚═╝░░╚═╝"
  )
  
  for line in "${logo[@]}"; do
    echo -e "${CYAN}${line}${RESET}"
    sleep 0.2
  done
  echo ""
  sleep 0.5
}

animate_logo

# -------------------------
# System Information
# -------------------------
system_info() {
  echo -e "${YELLOW}System Information:${RESET}"
  echo -e "Hostname: $(hostname)"
  echo -e "User: $(whoami)"
  echo -e "Directory: $(pwd)"
  echo -e "System: $(uname -srm)"
  echo -e "Uptime: $(uptime -p)"
  echo -e "Memory: $(free -h | awk '/Mem:/ {print $3"/"$2}')"
  echo -e "Disk: $(df -h / | awk 'NR==2 {print $3"/"$2 " ("$5")"}')"
  echo ""
}

# -------------------------
# Main Menu
# -------------------------
show_menu() {
  clear
  echo -e "${CYAN}========== MAIN MENU ==========${RESET}"
  echo -e "${GREEN}1) Install Panel"
  echo -e "2) Install Wing"
  echo -e "3) Update"
  echo -e "4) Uninstall"
  echo -e "5) Blueprint"
  echo -e "6) Cloudflare"
  echo -e "7) Change Theme"
  echo -e "9) System Info"
  echo -e "10) Exit${RESET}"
  echo -ne "${YELLOW}Enter your choice [1-10]: ${RESET}"
}

# -------------------------
# Execute Remote Script
# -------------------------
run_remote_script() {
  local url=$1
  local script_name=$(basename "$url" .sh)
  script_name=$(echo "$script_name" | sed 's/.*/\u&/')

  echo -e "${YELLOW}${BOLD}Running: ${CYAN}${script_name}${RESET}"
  local temp_script=$(mktemp)
  echo -e "${YELLOW}Downloading script...${RESET}"

  if curl -fsSL "$url" -o "$temp_script"; then
    echo -e "${GREEN}✔ Download successful${RESET}"
    chmod +x "$temp_script"
    bash "$temp_script"
    local exit_code=$?
    rm -f "$temp_script"
    if [ $exit_code -eq 0 ]; then
      echo -e "${GREEN}✔ Script executed successfully${RESET}"
    else
      echo -e "${RED}✘ Script execution failed with exit code: $exit_code${RESET}"
    fi
  else
    echo -e "${RED}✘ Failed to download script${RESET}"
  fi
  echo
  read -p "Press Enter to continue..."
}

# -------------------------
# Main Loop
# -------------------------
while true; do
  show_menu
  read -r choice
  case $choice in
    1) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/panel.sh" ;;
    2) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/wing.sh" ;;
    3) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/up.sh" ;;
    4) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/uninstall.sh" ;;
    5) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/blueprint.sh" ;;
    6) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/cloudflare.sh" ;;
    7) run_remote_script "https://raw.githubusercontent.com/ZtexXx/Zatex-ptero/refs/heads/main/th.sh" ;;
    9) system_info ;;
    10) echo -e "${RED}Exiting...${RESET}"; exit 0 ;;
    *) echo -e "${RED}${BOLD}Invalid option!${RESET}"; read -p "Press Enter to continue..." ;;
  esac
done
