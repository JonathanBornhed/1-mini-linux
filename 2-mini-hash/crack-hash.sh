#!/bin/bash

# Enkelt script för MD5-hashcracking med hashcat
# Användning: ./crack-hash.sh [HASH_FILE] [MASK]

HASH_FILE="${1:-my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"
HASH_TYPE="0"
ATTACK_MODE="3"
if ! command -v hashcat &> /dev/null; then
    echo "ERROR: hashcat är inte installerat!"
    echo "Installera med: sudo apt install hashcat"
    exit 1
fi

if [ ! -f "$HASH_FILE" ]; then
    echo "ERROR: Hashfilen hittades inte: $HASH_FILE"
    exit 1
fi
echo "=== Hashcat Professional MD5 Cracker ==="
hashcat --version | head -n 1
echo "=================="
echo "[*] Startar hashcat ..."
echo "=================="
hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3
echo "[!] Knäckta lösenord (--show):"
echo "=================="
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show
echo "=================="
echo "[*] Hashcat körning slutförd! Allt OK!"
