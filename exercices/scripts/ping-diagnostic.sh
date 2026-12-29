#!/usr/bin/env bash
# WebSupport - exercice : ping
# Lecture seule : aucune modification du système.
set -euo pipefail

valider() {
  [[ "$1" =~ ^[A-Za-z0-9._:-]+$ ]] || { echo "❌ Cible invalide : $1" >&2; exit 2; }
}
besoin() {
  command -v "$1" >/dev/null 2>&1 || { echo "❌ Outil manquant : $1 ($2)" >&2; exit 127; }
}

CIBLE="${1:-1.1.1.1}"
NB="${2:-4}"
valider "$CIBLE"
if ! [[ "$NB" =~ ^[0-9]+$ ]] || (( NB < 1 || NB > 100 )); then
  echo "❌ Nombre invalide (1-100)" >&2; exit 2
fi
besoin ping "paquet iputils-ping"

echo "🏓 Ping vers $CIBLE ($NB paquets)"
if ! SORTIE="$(ping -c "$NB" "$CIBLE" 2>&1)"; then
  echo "$SORTIE" | tail -n 3
  echo "🔴 Verdict : pas de réponse (hôte éteint, ICMP filtré ou réseau coupé)."
  exit 1
fi

PERTE="$(echo "$SORTIE" | grep -Eo '[0-9.]+% packet loss' | grep -Eo '^[0-9.]+' || true)"
STATS="$(echo "$SORTIE" | grep -E 'min/avg/max' | awk -F'= ' '{print $2}' || true)"
MOY="$(echo "$STATS" | awk -F'/' '{print $2}')"

echo "📉 Perte    : ${PERTE:-?} %"
echo "⏱️  Latence  : min/moy/max/gigue = ${STATS:-n/a}"

PERTE_INT="${PERTE%.*}"
if (( ${PERTE_INT:-0} >= 20 )); then
  echo "🔴 Verdict : perte élevée, connexion instable."
elif (( ${PERTE_INT:-0} > 0 )); then
  echo "🟠 Verdict : perte partielle, à surveiller."
elif awk "BEGIN{exit !(${MOY:-0} > 150)}"; then
  echo "🟠 Verdict : joignable mais latence élevée (${MOY} ms)."
else
  echo "🟢 Verdict : joignable, latence correcte (${MOY:-?} ms)."
fi
