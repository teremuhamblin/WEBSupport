#!/usr/bin/env bash
# WebSupport - exercice : dig
# Lecture seule : aucune modification du système.
set -euo pipefail

valider() {
  [[ "$1" =~ ^[A-Za-z0-9._:-]+$ ]] || { echo "❌ Cible invalide : $1" >&2; exit 2; }
}
besoin() {
  command -v "$1" >/dev/null 2>&1 || { echo "❌ Outil manquant : $1 ($2)" >&2; exit 127; }
}

DOMAINE="${1:-example.com}"
valider "$DOMAINE"
besoin dig "paquet dnsutils / bind-utils"

echo "📒 Diagnostic DNS pour $DOMAINE"
echo
STATUT="$(dig "$DOMAINE" A +noall +comments 2>/dev/null | grep -Eo 'status: [A-Z]+' | head -n1 | cut -d' ' -f2 || true)"
echo "📋 Statut : ${STATUT:-timeout}"
case "${STATUT:-}" in
  NOERROR)  echo "🟢 Le nom se résout." ;;
  NXDOMAIN) echo "🔴 Le nom n'existe pas." ; exit 1 ;;
  SERVFAIL) echo "🔴 Échec du serveur ou de DNSSEC." ; exit 1 ;;
  *)        echo "🔴 Pas de réponse exploitable." ; exit 1 ;;
esac

echo
for TYPE in A AAAA MX NS TXT; do
  REP="$(dig "$DOMAINE" "$TYPE" +short +time=3 +tries=1 | head -n 5)"
  printf '🔹 %-5s : %s\n' "$TYPE" "${REP:-(aucun)}" | sed 's/$//'
done

echo
echo "🌍 Comparaison des résolveurs (A) :"
for R in 1.1.1.1 9.9.9.9 8.8.8.8; do
  IP="$(dig @"$R" "$DOMAINE" A +short +time=3 +tries=1 | head -n 1)"
  MS="$(dig @"$R" "$DOMAINE" A +noall +stats +time=3 +tries=1 | grep -Eo 'Query time: [0-9]+' | grep -Eo '[0-9]+' || echo '?')"
  printf '   @%-8s -> %-16s (%s ms)\n' "$R" "${IP:-échec}" "$MS"
done
