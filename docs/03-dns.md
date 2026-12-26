# 3. DNS

Le DNS traduit un nom de domaine en adresse IP, comme un annuaire.

## Notions clés
- Hiérarchie : racine, TLD (`.fr`), domaine, sous-domaine.
- Résolveur, serveurs racine, serveurs faisant autorité.
- Enregistrements : `A`, `AAAA`, `CNAME`, `MX`, `TXT`, `NS`.
- Cache et TTL.

## À tester
```bash
dig exemple.com A
nslookup exemple.com
```
