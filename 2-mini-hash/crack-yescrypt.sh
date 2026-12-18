#!/bin/bash

# Yescrypt dictionary attack with John the Ripper
# Usage: ./crack-yescrypt.sh [SHADOW_FILE_OR_LINE]

INPUT="${1:-/etc/shadow}"
WORDLIST="/usr/share/wordlists/rockyou.txt"
TEMP_FILE=$(mktemp)

trap 'rm -f "$TEMP_FILE"' EXIT

if ! command -v john &> /dev/null || ! command -v unshadow &> /dev/null; then
    echo "ERROR: John the Ripper or unshadow is not installed."
    exit 1
fi

if [ ! -f "$WORDLIST" ]; then
    echo "ERROR: rockyou.txt not found."
    echo "Run: sudo gzip -dk /usr/share/wordlists/rockyou.txt.gz"
    exit 1
fi

if [ "$INPUT" = "/etc/shadow" ]; then
    echo "[*] Extracting hashes using unshadow..."
    sudo unshadow /etc/passwd "$INPUT" |
        awk -F: 'NF >= 2 && $2 != "" && $2 !~ /^[!*]/ {print $1 ":" $2}' > "$TEMP_FILE"
elif [ -f "$INPUT" ]; then
    echo "[*] Reading shadow file..."
    awk -F: 'NF >= 2 && $2 != "" && $2 !~ /^[!*]/ {print $1 ":" $2}' "$INPUT" > "$TEMP_FILE"
else
    echo "[*] Reading supplied shadow line..."
    printf '%s\n' "$INPUT" |
        awk -F: 'NF >= 2 && $2 != "" && $2 !~ /^[!*]/ {print $1 ":" $2}' > "$TEMP_FILE"
fi

if [ ! -s "$TEMP_FILE" ]; then
    echo "ERROR: No usable password hashes found."
    exit 1
fi

echo "[*] Starting John the Ripper..."
john --wordlist="$WORDLIST" "$TEMP_FILE"

echo "[*] Results:"
john --show "$TEMP_FILE"
