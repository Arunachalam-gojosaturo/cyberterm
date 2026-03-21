#!/data/data/com.termux/files/usr/bin/bash
# CYBERTERM — Neofetch-style startup
# Arunachalam (gojosaturo)

G='\033[0;32m'
C='\033[0;36m'
Y='\033[1;33m'
W='\033[1;37m'
D='\033[2m'
R='\033[0m'

USER=$(whoami 2>/dev/null || echo "root")
HOSTNAME=$(hostname 2>/dev/null || echo "android")
KERNEL=$(uname -r 2>/dev/null || echo "linux")
ARCH=$(uname -m 2>/dev/null || echo "arm64")
SHELL_NAME=$(basename $SHELL 2>/dev/null || echo "bash")
DATE=$(date "+%Y-%m-%d %H:%M")
UPTIME=$(uptime -p 2>/dev/null | sed 's/up //' || echo "always on")
MEM_TOTAL=$(free -m 2>/dev/null | awk '/Mem:/{print $2}' || echo "?")
MEM_USED=$(free -m 2>/dev/null | awk '/Mem:/{print $3}' || echo "?")
STORAGE=$(df -h /data 2>/dev/null | awk 'NR==2{print $3"/"$2}' || echo "?")
PACKAGES=$(dpkg -l 2>/dev/null | wc -l || echo "?")

echo ""
echo -e "${G}  ⬡  ██████╗ ██╗   ██╗██████╗ ███████╗██████╗${R}"
echo -e "${G}     ██╔════╝╚██╗ ██╔╝██╔══██╗██╔════╝██╔══██╗${R}"
echo -e "${G}     ██║      ╚████╔╝ ██████╔╝█████╗  ██████╔╝${R}"
echo -e "${G}     ██║       ╚██╔╝  ██╔══██╗██╔══╝  ██╔══██╗${R}"
echo -e "${G}     ╚██████╗   ██║   ██████╔╝███████╗██║  ██║${R}"
echo -e "${G}      ╚═════╝   ╚═╝   ╚═════╝ ╚══════╝╚═╝  ╚═╝${R}"
echo ""
echo -e "${D}  ─────────────────────────────────────────────${R}"
echo -e "${G}  user     ${R}${W}$USER${R}${D}@${R}${W}$HOSTNAME${R}"
echo -e "${G}  os       ${R}Android + CyberTerm"
echo -e "${G}  kernel   ${R}$KERNEL"
echo -e "${G}  arch     ${R}$ARCH"
echo -e "${G}  shell    ${R}$SHELL_NAME"
echo -e "${G}  memory   ${R}${MEM_USED}MB / ${MEM_TOTAL}MB"
echo -e "${G}  storage  ${R}$STORAGE"
echo -e "${G}  packages ${R}$PACKAGES"
echo -e "${G}  uptime   ${R}$UPTIME"
echo -e "${G}  time     ${R}$DATE"
echo -e "${D}  ─────────────────────────────────────────────${R}"
echo -e "${Y}  built by ${R}Arunachalam ${D}(gojosaturo)${R}"
echo -e "${D}  \"root access to every problem. no sudo needed.\"${R}"
echo ""
