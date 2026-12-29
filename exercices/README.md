<div align="center">

# 🧪 Exercices pratiques

![Version](https://img.shields.io/badge/🏷️_Version-v0.2.1-orange?style=for-the-badge)
![Fiches](https://img.shields.io/badge/📋_Fiches-3-orange?style=flat-square)
![Outils](https://img.shields.io/badge/🧰_Outils-ping%20•%20dig%20•%20traceroute-orange?style=flat-square)
![Niveau](https://img.shields.io/badge/🎯_Niveau-Débutant→Intermédiaire-orange?style=flat-square)
![Sécurité](https://img.shields.io/badge/🛡️_Mode-Lecture_seule-orange?style=flat-square)

**Apprendre en manipulant : trois outils de diagnostic pour observer Internet en direct.**

</div>

---

## 🗺️ Parcours

| Ordre | Fiche | Outil | Question à laquelle on répond | Chapitre | Durée |
|:---:|---|:---:|---|:---:|:---:|
| 1️⃣ | [🏓 Ping](01-ping.md) | `ping` | Est-ce que ça répond, et à quelle vitesse ? | [01](../docs/01-internet.md) • [02](../docs/02-adresses-ip.md) | ⏱️ 30 min |
| 2️⃣ | [📒 Dig](02-dig.md) | `dig` | Que dit le DNS à propos de ce nom ? | [03](../docs/03-dns.md) | ⏱️ 45 min |
| 3️⃣ | [🛰️ Traceroute](03-traceroute.md) | `traceroute` | Par où passent mes paquets ? | [01](../docs/01-internet.md) | ⏱️ 30 min |

```mermaid
flowchart LR
    S["🚨 « Le site ne s'ouvre pas »"] --> D{"📒 dig : le nom<br/>se résout ?"}
    D -->|❌ NXDOMAIN / SERVFAIL| DNS["🟠 Problème DNS"]
    D -->|✅ IP obtenue| P{"🏓 ping : l'IP<br/>répond ?"}
    P -->|❌ Pas de réponse| T{"🛰️ traceroute :<br/>où ça s'arrête ?"}
    P -->|✅ Réponses| SRV["🔴 Problème serveur ou service<br/>(curl -I, nc -zv)"]
    T --> NET["🔵 Problème réseau / routage"]
    style D fill:#f0883e22,stroke:#f0883e
    style P fill:#f0883e22,stroke:#f0883e
    style T fill:#f0883e22,stroke:#f0883e

```

## 🧰 Prérequis

| Outil | Linux (Debian/Ubuntu) | macOS | Windows |
|---|---|---|---|
| `ping` | inclus (`iputils-ping`) | inclus | inclus |
| `dig` | `sudo apt install dnsutils` | inclus | `nslookup` ou WSL |
| `traceroute` | `sudo apt install traceroute` | inclus | `tracert` ou WSL |

> 💡 Sous Windows, le plus simple est d'utiliser **WSL** : toutes les commandes de ces fiches s'y exécutent telles quelles.

## 🛡️ Règles d'or

- ✅ Les commandes sont en **lecture seule** : elles observent, elles ne modifient rien.
- 🎯 Cibles recommandées : `1.1.1.1` (Cloudflare), `example.com` (domaine réservé à la documentation par l'IANA), vos propres machines.
- ❌ N'utilisez jamais ces outils en boucle ou en masse contre des tiers.
- ⚠️ Les exemples de sortie sont **illustratifs** : vos adresses, latences et sauts seront différents.

## 🤖 Scripts d'aide

Chaque fiche a son script de diagnostic dans [`scripts/`](scripts/). Ils sont écrits en Bash (`set -euo pipefail`), en lecture seule, et acceptent la cible en argument.

| Script | Usage | Ce qu'il fait |
|---|---|---|
| 🏓 `ping-diagnostic.sh` | `./ping-diagnostic.sh [cible] [nombre]` | Perte, latence moyenne, verdict |
| 📒 `dig-diagnostic.sh` | `./dig-diagnostic.sh [domaine]` | Statut, enregistrements, comparaison de résolveurs |
| 🛰️ `traceroute-diagnostic.sh` | `./traceroute-diagnostic.sh [cible]` | Nombre de sauts, sauts muets, dernier saut atteint |

```bash
chmod +x exercices/scripts/*.sh
./exercices/scripts/ping-diagnostic.sh 1.1.1.1 4

```

## 📈 Suivi de la couverture

Après avoir ajouté ou terminé des fiches, mettez à jour `.github/badges/exercises-coverage.json` pour que le badge du README reflète l'avancement.
