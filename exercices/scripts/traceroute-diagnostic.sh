#!/usr/bin/env bash
# WebSupport - exercice : traceroute
# Lecture seule : aucune modification du système.
set -euo pipefail

valider() {
  [[ "$1" =~ ^[A-Za-z0-9._:-]+$ ]] || { echo "❌ Cible invalide : $1" >&2; exit 2; }
}
besoin() {
  command -v "$1" >/dev/null 2>&1 || { echo "❌ Outil manquant : $1 ($2)" >&2; exit 127; }
}

CIBLE="${1:-example.com}"
valider "$CIBLE"
if command -v traceroute >/dev/null 2>&1; then
  OUTIL=(traceroute -n -m 20 -q 1 -w 2)
elif command -v tracepath >/dev/null 2>&1; then
  OUTIL=(tracepath -n)
else
  besoin traceroute "paquet traceroute"
fi

echo "🛰️  Trace vers $CIBLE (20 sauts max)"
SORTIE="$("${OUTIL[@]}" "$CIBLE" 2>&1 || true)"
echo "$SORTIE"
echo

SAUTS="$(echo "$SORTIE" | grep -Ec '^ *[0-9]+ ' || true)"
MUETS="$(echo "$SORTIE" | grep -Ec '^ *[0-9]+ +\*' || true)"
DERNIER="$(printf '%s\n' "$SORTIE" | awk '/^ *[0-9]+ /{ligne=$0} END{print ligne}')"

echo "🔢 Sauts affichés : $SAUTS"
echo "🔇 Sauts muets    : $MUETS"
echo "📍 Dernière ligne : $DERNIER"

# shellcheck disable=SC2337 # branche atteignable selon la sortie de traceroute
if echo "$DERNIER" | grep -q '\*'; then
  echo "🟠 La destination ne répond pas aux sondes (filtrage possible). Tester : nc -zv $CIBLE 443"
else
  echo "🟢 La destination est atteinte."
fi
