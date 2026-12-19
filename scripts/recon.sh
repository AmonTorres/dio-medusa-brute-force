#!/usr/bin/env bash
# Reconhecimento do alvo com Nmap (laboratório isolado)
# Uso: ./recon.sh <IP_DO_ALVO>
set -euo pipefail

ALVO="${1:-192.168.56.101}"

echo "[*] Hosts ativos na rede host-only:"
nmap -sn 192.168.56.0/24

echo
echo "[*] Serviços e versões no alvo ${ALVO}:"
nmap -sV -p 21,80,139,445 "${ALVO}"
