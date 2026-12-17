#!/bin/bash
echo "=================================="
echo "     LINUX INFORMATIONSGATHERING"
echo "=================================="
echo ""
echo "[*] Systeminformation"
echo "[*] Kernel och systeminformation"
uname -a
echo ""
echo "[*] Processorinformation"
lscpu | grep "Model name"
echo ""
echo "[*] RAM-information"
free -h
echo ""
echo "[*] Lagringsinformation"
lsblk
echo ""
echo "[*] Nätverksinformation"
ip addr
echo ""
echo "[*] Lyssnande portar"
ss -tuln
echo ""
echo "[*] Aktiva systemtjänster"
systemctl --no-pager list-units --type=service --state=running
echo ""
echo "[*] Användarinformation"
cat /etc/passwd | cut -d: -f1
echo ""
echo "[*] Användare med Bash-skal"
grep "/bin/bash" /etc/passwd
echo ""
echo "[*] Användare med sudo-behörighet"
getent group sudo
echo ""
echo "[*] Lösenordsstatus för postgres"
sudo passwd -S postgres
echo ""
echo "[*] Tillgängliga paketuppdateringar"
apt list --upgradable 2>/dev/null | wc -l
echo ""
echo "[*] Topp 10 processer efter CPU-användning"
ps aux --sort=-%cpu | head -n 10
echo ""
